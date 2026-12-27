"
LogEntryPresenter
"
Class {
	#name : 'LogEntryBrowser',
	#superclass : 'SpPresenterWithModel',
	#instVars : [
		'table'
	],
	#category : 'LogAnalyser',
	#package : 'LogAnalyser'
}

{ #category : 'layout' }
LogEntryBrowser >> defaultLayout [
	^ SpBoxLayout newTopToBottom
		add: table;
		yourself
]

{ #category : 'initialization' }
LogEntryBrowser >> initialize [
	super initialize.
	self rebuildColumns.
]

{ #category : 'initialization' }
LogEntryBrowser >> initializePresenters [
table := self newTable
		showColumnHeaders;
		beResizable;
		activateOnDoubleClick;
		whenActivatedDo: [ :selection |
			(LogEntryFormPresenter on: (selection selectedItem)) open. 'opening' crTrace ];
		yourself.
	self model ifNotNil: [ self rebuildColumns ]
]

{ #category : 'as yet unclassified' }
LogEntryBrowser >> rebuildColumns [

	| keys |
	keys := Set new.
	self model do: [ :entry | keys addAll: (entry class allInstVarNames collect: [ :name | name ]) ].
	keys := keys asSortedCollection.
	table columns: OrderedCollection new.
	keys do: [ :key |
			table addColumn: (SpStringTableColumn title: key evaluated: [ :entry |
						 | selector value |
						 selector := key asSymbol.
						 value := (entry class canUnderstand: selector)
							          ifTrue: [ entry perform: selector ]
							          ifFalse: [ (entry class hasInstVarNamed: key) ifTrue: [ entry instVarNamed: key ] ].
						 value ifNil: [ '' ] ifNotNil: [ value asString ] ]) ].
	table addColumn: (SpStringTableColumn title: 'class' evaluated: [ :entry | entry class name ]).
	table items: self model
]

{ #category : 'initialization' }
LogEntryBrowser >> setModelBeforeInitialization: aCollection [
	super setModelBeforeInitialization: aCollection
	"do not call rebuildColumns here"
]
