"
LogEntry
"
Class {
	#name : 'LogEntry',
	#superclass : 'Object',
	#instVars : [
		'time',
		'command',
		'title'
	],
	#category : 'LogAnalyser',
	#package : 'LogAnalyser'
}

{ #category : 'instance creation' }
LogEntry class >> fromJsonString: jsonString [
	| dict typeName class instance |
	dict := NeoJSONReader fromString: jsonString.
	typeName := dict at: '$type' ifAbsent: [ self name ].
	class := Smalltalk globals
		at: typeName asSymbol
		ifAbsent: [ self error: 'Unknown log entry type: ', typeName ].
	instance := class new.
	dict keysAndValuesDo: [ :key :value |
		key = '$type' ifFalse: [
			| setter |
			setter := (key , ':') asSymbol.
			(class canUnderstand: setter)
				ifTrue: [ instance perform: setter with: value ]
				ifFalse: [ "optional: store unknown fields or ignore" ] ] ].
	^ instance
]

{ #category : 'accessing' }
LogEntry >> command [

	^ command
]

{ #category : 'accessing' }
LogEntry >> command: anObject [

	command := anObject
]

{ #category : 'accessing' }
LogEntry >> time [

	^ time
]

{ #category : 'accessing' }
LogEntry >> time: anObject [

	time := anObject
]

{ #category : 'accessing' }
LogEntry >> title [

	^ title
]

{ #category : 'accessing' }
LogEntry >> title: anObject [

	title := anObject
]
