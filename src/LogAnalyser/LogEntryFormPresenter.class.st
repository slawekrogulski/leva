"
LogEntryFormPresenter
"
Class {
	#name : 'LogEntryFormPresenter',
	#superclass : 'SpPresenterWithModel',
	#category : 'LogAnalyser',
	#package : 'LogAnalyser'
}

{ #category : 'instance creation' }
LogEntryFormPresenter class >> openOn: aLogEntry [
	^ self new
		setModelBeforeInitialization: aLogEntry;
		open;
		yourself
]

{ #category : 'initialization' }
LogEntryFormPresenter >> initializePresenters [
	"built dynamically in setModelBeforeInitialization:"
	
	self model ifNotNil: [ self rebuildForm ]
]

{ #category : 'initialization' }
LogEntryFormPresenter >> initializeWindow: aWindowPresenter [
	| fieldCount height |
	super initializeWindow: aWindowPresenter.
	fieldCount := 1. "class name"
	self model ifNotNil: [ fieldCount := fieldCount + self model class allInstVarNames size ].
	height := fieldCount * 28 + 80. "tune the numbers to taste"
	aWindowPresenter
		title: (self model ifNil: [ 'Log Entry' ] ifNotNil: [ self model class name ]);
		initialExtent: 1020 @ height
]

{ #category : 'layout' }
LogEntryFormPresenter >> rebuildForm [

	| fields grid keyWidth |
	self model ifNil: [ ^ self ].
	fields := OrderedCollection new.
	fields add: 'class' -> self model class name.
	fields addAll: (self model class allInstVarNames collect: [ :name |
				 | value |
				 value := self model instVarNamed: name.
				 name -> (value ifNil: [ '' ] ifNotNil: [ :v | v asString ]) ]).
	keyWidth := 90.
	grid := SpGridLayout new
		        beColumnNotHomogeneous;
		        beRowNotHomogeneous;
		        yourself.
	fields withIndexDo: [ :pair :index |
			| keyLabel valueLabel |
			keyLabel := self newLabel
				            label: pair key;
				            "hAlignStart;"yourself.
			valueLabel := self newLabel
				              label: pair value;
				              "hAlignStart;"yourself.
			grid
				add: keyLabel atPoint: 1 @ index;
				add: valueLabel atPoint: 2 @ index ].
	grid
		column: 1 withConstraints: [ :c | c beNotExpand ];
		column: 2 withConstraints: [ :c | c beExpand ];
		rowSpacing: 10;
		columnSpacing: 12.
	self layout: grid
]

{ #category : 'initialization' }
LogEntryFormPresenter >> setModelBeforeInitialization: anEntry [
	super setModelBeforeInitialization: anEntry
	"do not rebuild here"
]

{ #category : 'accessing' }
LogEntryFormPresenter >> windowTitle [
	^ self model class name
]
