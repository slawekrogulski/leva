"
LogEntryListPresenter
"
Class {
	#name : 'LogEntryListPresenter',
	#superclass : 'SpPresenterWithModel',
	#instVars : [
		'itemPresenters'
	],
	#category : 'LogAnalyser',
	#package : 'LogAnalyser'
}

{ #category : 'instance creation' }
LogEntryListPresenter class >> openOn: aCollectionOfLogEntries [
	^ (self on: aCollectionOfLogEntries) open
]

{ #category : 'layout' }
LogEntryListPresenter >> defaultLayout [
	^ SpBoxLayout newTopToBottom
]

{ #category : 'initialization' }
LogEntryListPresenter >> initializePresenters [
	| box |
	itemPresenters := (self model ifNil: [ #() ]) collect: [ :entry |
		"(self instantiate: LogEntryListItemPresenter)
			setModelBeforeInitialization: entry;
			yourself"
			self instantiate: LogEntryListItemPresenter on: entry ].
	box := SpBoxLayout newTopToBottom
		spacing: 6;
		yourself.
	itemPresenters do: [ :item |
		| height |
		height := (1 + item model class allInstVarNames size) * 26 + 8.
		box add: item withConstraints: [ :c |
			c expand: false; height: height ]
		"box add: item expand: false" ].
	self layout: (SpScrollableLayout new
		child: box;
		yourself).
	"self layout: box."
	self needRebuild: true.

]

{ #category : 'initialization' }
LogEntryListPresenter >> initializeWindow: aWindowPresenter [
	super initializeWindow: aWindowPresenter.
	aWindowPresenter
		title: 'Log Entries';
		initialExtent: 1560 @ 1000
]

{ #category : 'initialization' }
LogEntryListPresenter >> setModelBeforeInitialization: aCollection [
	super setModelBeforeInitialization: aCollection asOrderedCollection
]
