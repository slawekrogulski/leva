"
LogEntryListItemPresenter
"
Class {
	#name : 'LogEntryListItemPresenter',
	#superclass : 'SpPresenterWithModel',
	#category : 'LogAnalyser',
	#package : 'LogAnalyser'
}

{ #category : 'instance creation' }
LogEntryListItemPresenter class >> openOn: logEntry [
	^ (self on: logEntry) open
]

{ #category : 'layout' }
LogEntryListItemPresenter >> defaultLayout [
	^ SpBoxLayout newTopToBottom
]

{ #category : 'accessing' }
LogEntryListItemPresenter >> fields [ 
| fields |
fields := OrderedCollection new.
	fields add: 'class' -> self model class name.
	fields addAll: (self model class allInstVarNames collect: [ :name |
				 | value |
				 value := self model instVarNamed: name.
				 name -> (value ifNil: [ '' ] ifNotNil: [ :v | v asString ]) ]).
^fields.
]

{ #category : 'initialization' }
LogEntryListItemPresenter >> initializePresenters [
	self rebuildForm
]

{ #category : 'layout' }
LogEntryListItemPresenter >> rebuildForm [
	| grid  |
	self model ifNil: [ ^ self ].
	grid := SpGridLayout new
		        beColumnNotHomogeneous;
		        beRowNotHomogeneous;
		        yourself.
	self fields withIndexDo: [ :pair :index |
			| keyLabel valueLabel |
			keyLabel := self newLabel
				            label: pair key;
				            yourself.
			valueLabel := self newLabel
				              label: pair value;
				              yourself.
			grid
				add: keyLabel atPoint: 1 @ index;
				add: valueLabel atPoint: 2 @ index.
			grid row: index withConstraints: [ :c | c beNotExpand ] ].
	grid
		column: 1 withConstraints: [ :c | c beNotExpand ];
		column: 2 withConstraints: [ :c | c beExpand ];
		rowSpacing: 4;
		columnSpacing: 12.
	self layout: grid
]

{ #category : 'initialization' }
LogEntryListItemPresenter >> setModelBeforeInitialization: aLogEntry [
	super setModelBeforeInitialization: aLogEntry.
	"self rebuildForm ."
]
