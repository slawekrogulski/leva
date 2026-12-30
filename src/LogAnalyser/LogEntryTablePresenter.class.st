"
LogEntryTablePresenter
"
Class {
	#name : 'LogEntryTablePresenter',
	#superclass : 'SpPresenterWithModel',
	#instVars : [
		'table'
	],
	#category : 'LogAnalyser',
	#package : 'LogAnalyser'
}

{ #category : 'instance creation' }
LogEntryTablePresenter class >> openOn: aCollection [
	^ (self on: aCollection) open
]

{ #category : 'building' }
LogEntryTablePresenter >> buildTree [
	"Group entries: Year → Month → Week → leaves"
	| byYear |
	byYear := (self model ifNil: [ #() ]) groupedBy: [ :entry | (DateAndTime fromString: entry time) year ].
	^ byYear keys asSortedCollection  collect: [ :year |
		| yearNode months |
		months := (byYear at: year) groupedBy: [ :entry | (DateAndTime fromString: entry time) asMonth.].
		yearNode := LogTreeNode new
			label: year asString;
			children: (((months keys) asSortedCollection: [:a :b | a index < b index ]) collect: [ :month |
				| monthNode weeks |
				weeks := (months at: month) groupedBy: [ :entry | (DateAndTime fromString: entry time) asWeek index ].
				monthNode := LogTreeNode new
					label: month name;
					children: (weeks keys "asSortedCollection" collect: [ :week |
						| weekNode entries |
						entries := (weeks at: week) asSortedCollection: [ :a :b | 
							(DateAndTime fromString: a time) < (DateAndTime fromString: b time) ].
						weekNode := LogTreeNode new
							label: 'W' , week asString;
							children: (entries collect: [ :e |
								LogTreeNode new
									label: e class name;
									title: (e title ifNil: [ '' ]);
									date: ((DateAndTime fromString: e time) asDate asString);
									entry: e;
									yourself ]);
							yourself.
						weekNode ]);
					yourself.
				monthNode ]);
			yourself.
		yearNode ]
]

{ #category : 'as yet unclassified' }
LogEntryTablePresenter >> buildTree2 [
	| byYear |
	byYear := (self model ifNil: [ #() ]) groupedBy: [ :entry |
		(DateAndTime fromString: entry time) year ].
	^ byYear keys asSortedCollection collect: [ :year |
		| months |
		months := (byYear at: year) groupedBy: [ :entry | (DateAndTime fromString: entry time) asDate monthIndex ].
		LogTreeNode new
			label: year asString;
			children: (months keys asSortedCollection collect: [ :month |
				| weeks |
				weeks := (months at: month) groupedBy: [ :entry | (DateAndTime fromString: entry time) asDate asWeek index ].
				LogTreeNode new
					label: month asString;
					children: (weeks keys asSortedCollection collect: [ :week |
						| entries |
						entries := (weeks at: week) asSortedCollection: [ :a :b | (DateAndTime fromString: a time) < (DateAndTime fromString: b time) ].
						LogTreeNode new
							label: 'W' , week asString , ' (' , entries size asString , ')';
							children: (entries collect: [ :e |
								LogTreeNode new
									label: e class name;
									title: (e title ifNil: [ '' ]);
									entry: e;
									yourself ]);
							yourself ]);
					yourself ]);
			yourself ]
]

{ #category : 'layout' }
LogEntryTablePresenter >> defaultLayout [
	^ SpBoxLayout newTopToBottom
		add: table;
		yourself
]

{ #category : 'initialization' }
LogEntryTablePresenter >> initializePresenters [
	table := self newTreeTable
		addColumn:( (SpStringTableColumn
			title: 'Period'
			evaluated: #label) 
			width: 150);
		addColumn: ( (SpStringTableColumn 
		  title: '###'
		  evaluated: #showCount ) 
		  width: 50; 
		  displayAlignment: [ :e | SpColumnAlignment right ] );
		addColumn: ((SpStringTableColumn
			title: 'Date'
			evaluated: #date) 
			width: 120;
			displayAlignment: [:e | SpColumnAlignment right] );
		addColumn: ((SpStringTableColumn 
		  title: ''
		  evaluated: #titleOrFileIcon)
		  width: 20;
		  displayAlignment: [:e | SpColumnAlignment center ]);
		addColumn: (SpStringTableColumn
			title: 'Title'
			evaluated: #titleOrFile);
		roots: self buildTree;
		children: [ :node | node children ];
		whenActivatedDo: [ :n | n selectedItem ifNotNil: [ :e | e inspect ] ]
		yourself
]

{ #category : 'initialization' }
LogEntryTablePresenter >> initializeWindow: aWindowPresenter [
	super initializeWindow: aWindowPresenter.
	aWindowPresenter
		title: 'Log Entries by Date';
		initialExtent: 1200 @ 1800
]

{ #category : 'initialization' }
LogEntryTablePresenter >> setModelBeforeInitialization: aCollection [
	super setModelBeforeInitialization: aCollection asOrderedCollection
]
