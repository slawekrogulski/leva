"
LogAnalyser
"
Class {
	#name : 'LogAnalyser',
	#superclass : 'Object',
	#instVars : [
		'records'
	],
	#category : 'LogAnalyser',
	#package : 'LogAnalyser'
}

{ #category : 'loading' }
LogAnalyser >> load [ 
"| filePath |

filePath := '/run/media/spr/BACKUP001/Downloads/download_best.json.log' asFileReference.
filePath := '/Volumes/DATAX01/Downloads/download_best.json.log' asFileReference ."
"Or: filePath := UIManager default chooseExistingFileReference: 'Select JSONL log' extensions: #('jsonl' 'ndjson' 'log' 'txt')."

  records := self logFileStreamDo: "[ :stream |
	|col |
	col := OrderedCollection new.
	1 to: 10 do: [:i | 
		|e| 
		e := stream nextLine trimBoth. 
		col add: e. e traceCr. '---' traceCr.].
	""(stream next: 10) do: [:e | col add: e. Transcript show: (e asString);cr.].""
	col ]."
  [ :stream |
	| col |
	col := OrderedCollection new.
	[ stream atEnd ] whileFalse: [
		| line |
		line := stream nextLine trimBoth.
		line ifNotEmpty: [
			[ col add: (LogEntry fromJsonString: line) ]
				on: Error
				do: [ :ex | Transcript show: 'Skipped: '; show: line; cr ] ] ] .
		col ].
	records ifNil: [ Transcript show: 'file was not found'; cr. ]
"
records := OrderedCollection new.
filePath readStreamDo: [ :stream |
	[ stream atEnd ] whileFalse: [
		| line |
		line := stream nextLine trimBoth.
		line ifNotEmpty: [
			[ records add: (STONJSON fromString: line) ]
				on: Error
				do: [ :ex |
					Transcript show: 'Skipped bad line: '; show: line; cr ]
		]
	]
].
"
]

{ #category : 'log' }
LogAnalyser >> logFileName [ 
  ^'download_best.json.log'.
]

{ #category : 'as yet unclassified' }
LogAnalyser >> logFilePaths [
  ^#(
    '/run/media/spr/BACKUP001/Downloads/'
    '/Volumes/DATAX01/Downloads/'
    '/run/media/spr/WHITEBUF01/Downloads/'
    )
]

{ #category : 'accessing' }
LogAnalyser >> logFileStreamDo: aBlock [
  | fileRef |
  ^self logFilePaths 
    detect:  [ :path | fileRef := (path ,self logFileName) asFileReference. fileRef isFile ] 
    ifFound: [ :path | Transcript show: ('found log: ',fileRef asString);cr .fileRef readStreamDo: aBlock ] 
    ifNone: [ nil ]
    "ifNone: [ NotFound signal: 'log file not found' ]"

]

{ #category : 'accessing' }
LogAnalyser >> records [
  ^records

]
