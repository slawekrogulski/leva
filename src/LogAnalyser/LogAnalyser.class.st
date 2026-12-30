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

records := OrderedCollection new.
self logFileStreamDo: [ :stream |
	[ stream atEnd ] whileFalse: [
		| line |
		line := stream nextLine trimBoth.
		line ifNotEmpty: [
			[ records add: (LogEntry fromJsonString: line) ]
				on: Error
				do: [ :ex | Transcript show: 'Skipped: '; show: line; cr ] ] ] ].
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
  |fps|
  fps := OrderedCollection new.
  fps add: '/run/media/spr/BACKUP001/Downloads/'.
  fps add: '/Volumes/DATAX01/Downloads/'.
  ^#('/run/media/spr/BACKUP001/Downloads/' '/Volumes/DATAX01/Downloads/')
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
