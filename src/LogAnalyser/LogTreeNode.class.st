"
LogTreeNode
"
Class {
	#name : 'LogTreeNode',
	#superclass : 'Object',
	#instVars : [
		'label',
		'title',
		'children',
		'entry',
		'date'
	],
	#category : 'LogAnalyser',
	#package : 'LogAnalyser'
}

{ #category : 'accessing' }
LogTreeNode >> children [
	^ children ifNil: [ #() ]
]

{ #category : 'accessing' }
LogTreeNode >> children: aCollection [
	children := aCollection
]

{ #category : 'accessing' }
LogTreeNode >> count [
	^ entry
		ifNotNil: [ 1 ]
		ifNil: [ self children sum: #count ]
]

{ #category : 'accessing' }
LogTreeNode >> date [
	^ date ifNil: [ '' ]
]

{ #category : 'accessing' }
LogTreeNode >> date: aString [
	date := aString
]

{ #category : 'accessing' }
LogTreeNode >> entry [
	^ entry
]

{ #category : 'accessing' }
LogTreeNode >> entry: aLogEntry [
	entry := aLogEntry
]

{ #category : 'accessing' }
LogTreeNode >> file [
  ^entry ifNotNil: [ entry file asFileReference basename ]
]

{ #category : 'accessing' }
LogTreeNode >> label [
	^ label ifNil: [ '' ] ifNotNil: [ children ifNil: [ label ] ifNotNil: [label ", ' (', self count asString , ')'"]]
]

{ #category : 'accessing' }
LogTreeNode >> label: aString [
	label := aString
]

{ #category : 'as yet unclassified' }
LogTreeNode >> showCount [
  ^ children ifNotNil: [ self count asString ] ifNil: [ '' ]
]

{ #category : 'accessing' }
LogTreeNode >> title [
	^ title ifNil: [ '' ]
]

{ #category : 'accessing' }
LogTreeNode >> title: aString [
	title := aString
]

{ #category : 'as yet unclassified' }
LogTreeNode >> titleOrFile [
  ^children ifNil: [self title ifEmpty: [ self file ]] ifNotNil: [ '' ]
]

{ #category : 'as yet unclassified' }
LogTreeNode >> titleOrFileIcon [
  ^children ifNil: [ self title ifEmpty: [ 'F' ] ifNotEmpty: ['T'] ] ifNotNil: [ '' ]
]
