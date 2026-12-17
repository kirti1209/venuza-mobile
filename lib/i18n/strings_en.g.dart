///
/// Generated file. Do not edit.
///
// coverage:ignore-file
// ignore_for_file: type=lint, unused_import
// dart format off

part of 'strings.g.dart';

// Path: <root>
typedef TranslationsEn = Translations; // ignore: unused_element
class Translations with BaseTranslations<AppLocale, Translations> {
	/// Returns the current translations of the given [context].
	///
	/// Usage:
	/// final t = Translations.of(context);
	static Translations of(BuildContext context) => InheritedLocaleData.of<AppLocale, Translations>(context).translations;

	/// You can call this constructor and build your own translation instance of this locale.
	/// Constructing via the enum [AppLocale.build] is preferred.
	Translations({Map<String, Node>? overrides, PluralResolver? cardinalResolver, PluralResolver? ordinalResolver, TranslationMetadata<AppLocale, Translations>? meta})
		: assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
		  _meta = meta ?? TranslationMetadata(
		    locale: AppLocale.en,
		    overrides: overrides ?? {},
		    cardinalResolver: cardinalResolver,
		    ordinalResolver: ordinalResolver,
		  ) {
		_meta.setFlatMapFunction(_flatMapFunction);
	}

	/// Metadata for the translations of <en>.
	final TranslationMetadata<AppLocale, Translations> _meta;
	@override TranslationMetadata<AppLocale, Translations> get $meta => _meta;

	/// Access flat map
	dynamic operator[](String key) => _meta.getTranslation(key);

	late final Translations _root = this; // ignore: unused_field

	Translations $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => Translations(meta: meta ?? this.$meta);

	// Translations
	late final Translations$app$en app = Translations$app$en.internal(_root);
	late final Translations$nav$en nav = Translations$nav$en.internal(_root);
	late final Translations$common$en common = Translations$common$en.internal(_root);
	late final Translations$splash$en splash = Translations$splash$en.internal(_root);
	late final Translations$onboarding$en onboarding = Translations$onboarding$en.internal(_root);
	late final Translations$auth$en auth = Translations$auth$en.internal(_root);
	late final Translations$location$en location = Translations$location$en.internal(_root);
	late final Translations$home$en home = Translations$home$en.internal(_root);
	late final Translations$explore$en explore = Translations$explore$en.internal(_root);
	late final Translations$favorites$en favorites = Translations$favorites$en.internal(_root);
	late final Translations$tickets$en tickets = Translations$tickets$en.internal(_root);
	late final Translations$profile$en profile = Translations$profile$en.internal(_root);
	late final Translations$notifications$en notifications = Translations$notifications$en.internal(_root);
	late final Translations$eventDetails$en eventDetails = Translations$eventDetails$en.internal(_root);
	late final Translations$seating$en seating = Translations$seating$en.internal(_root);
	late final Translations$seatView$en seatView = Translations$seatView$en.internal(_root);
	late final Translations$booking$en booking = Translations$booking$en.internal(_root);
	late final Translations$payment$en payment = Translations$payment$en.internal(_root);
	late final Translations$confirmation$en confirmation = Translations$confirmation$en.internal(_root);
	late final Translations$digitalTicket$en digitalTicket = Translations$digitalTicket$en.internal(_root);
	late final Translations$status$en status = Translations$status$en.internal(_root);
}

// Path: app
class Translations$app$en {
	Translations$app$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Venuza'
	String get name => 'Venuza';

	/// en: 'Book Your Seat. Experience Your View.'
	String get tagline => 'Book Your Seat. Experience Your View.';
}

// Path: nav
class Translations$nav$en {
	Translations$nav$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Home'
	String get home => 'Home';

	/// en: 'Explore'
	String get explore => 'Explore';

	/// en: 'My Tickets'
	String get tickets => 'My Tickets';

	/// en: 'Favorites'
	String get favorites => 'Favorites';

	/// en: 'Profile'
	String get profile => 'Profile';
}

// Path: common
class Translations$common$en {
	Translations$common$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Continue'
	String get continueAction => 'Continue';

	/// en: 'Skip'
	String get skip => 'Skip';

	/// en: 'Allow'
	String get allow => 'Allow';

	/// en: 'Cancel'
	String get cancel => 'Cancel';

	/// en: 'Confirm'
	String get confirm => 'Confirm';

	/// en: 'Retry'
	String get retry => 'Retry';

	/// en: 'Save'
	String get save => 'Save';

	/// en: 'Share'
	String get share => 'Share';

	/// en: 'Search'
	String get search => 'Search';

	/// en: 'Close'
	String get close => 'Close';

	/// en: 'Back'
	String get back => 'Back';

	/// en: 'Done'
	String get done => 'Done';

	/// en: 'Loading…'
	String get loading => 'Loading…';

	/// en: 'Something went wrong.'
	String get errorGeneric => 'Something went wrong.';

	/// en: 'You're offline.'
	String get offline => 'You\'re offline.';

	/// en: 'Nothing here yet.'
	String get empty => 'Nothing here yet.';

	/// en: 'See all'
	String get seeAll => 'See all';

	/// en: 'Log out'
	String get logout => 'Log out';

	/// en: 'Delete'
	String get delete => 'Delete';

	/// en: 'Undo'
	String get undo => 'Undo';

	/// en: 'Pay'
	String get pay => 'Pay';

	/// en: 'Next'
	String get next => 'Next';

	/// en: 'Get started'
	String get getStarted => 'Get started';
}

// Path: splash
class Translations$splash$en {
	Translations$splash$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Venuza'
	String get title => 'Venuza';

	/// en: '360° Sightline Engine'
	String get badge => '360° Sightline Engine';

	/// en: 'Book Your Seat. '
	String get taglineLead => 'Book Your Seat. ';

	/// en: 'Experience Your View.'
	String get taglineAccent => 'Experience Your View.';

	/// en: 'v$version'
	String version({required Object version}) => 'v${version}';

	/// en: 'Stadiums'
	String get venueStadiums => 'Stadiums';

	/// en: 'Concerts'
	String get venueConcerts => 'Concerts';

	/// en: 'Cinema'
	String get venueCinema => 'Cinema';

	/// en: 'Stage'
	String get venueStage => 'Stage';

	/// en: 'PREPARING LIVE VENUES'
	String get loadingLabel => 'PREPARING LIVE VENUES';

	/// en: 'Loading venues'
	String get loadingSemantics => 'Loading venues';

	/// en: 'Curated live sports, concerts & cinema'
	String get footer => 'Curated live sports, concerts & cinema';
}

// Path: onboarding
class Translations$onboarding$en {
	Translations$onboarding$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: '$current / $total'
	String stepLabel({required Object current, required Object total}) => '${current} / ${total}';

	/// en: 'Skip'
	String get skip => 'Skip';

	/// en: 'Next'
	String get next => 'Next';

	/// en: 'Get Started'
	String get getStarted => 'Get Started';

	/// en: 'Auto-swiping · Swipe or tap'
	String get autoSwipeHint => 'Auto-swiping · Swipe or tap';

	/// en: 'Swipe or tap'
	String get manualSwipeHint => 'Swipe or tap';

	/// en: 'Swipe to review'
	String get finalPageHint => 'Swipe to review';

	/// en: 'Step $current of $total'
	String progressLabel({required Object current, required Object total}) => 'Step ${current} of ${total}';

	/// en: 'DISCOVER LIVE'
	String get step1Eyebrow => 'DISCOVER LIVE';

	/// en: 'Find the night you want to see.'
	String get step1Title => 'Find the night\nyou want to see.';

	/// en: 'Browse stadiums, concerts, cinema, and stage events near you.'
	String get step1Body => 'Browse stadiums, concerts, cinema, and stage events near you.';

	/// en: 'Live Tonight · Arena'
	String get step1Badge => 'Live Tonight · Arena';

	/// en: 'Doors Open'
	String get step1Status => 'Doors Open';

	/// en: 'Venue'
	String get step1Stat1Label => 'Venue';

	/// en: 'City Arena'
	String get step1Stat1Value => 'City Arena';

	/// en: 'Start'
	String get step1Stat2Label => 'Start';

	/// en: '7:30 PM'
	String get step1Stat2Value => '7:30 PM';

	/// en: 'From'
	String get step1Stat3Label => 'From';

	/// en: '₹1,499'
	String get step1Stat3Value => '₹1,499';

	/// en: 'CHOOSE YOUR SEAT'
	String get step2Eyebrow => 'CHOOSE YOUR SEAT';

	/// en: 'Lock the section that fits you.'
	String get step2Title => 'Lock the section\nthat fits you.';

	/// en: 'Compare rows, prices, and sightlines before you book.'
	String get step2Body => 'Compare rows, prices, and sightlines before you book.';

	/// en: 'Seat Map · Sec A4'
	String get step2Badge => 'Seat Map · Sec A4';

	/// en: 'Available'
	String get step2Status => 'Available';

	/// en: 'Section'
	String get step2Stat1Label => 'Section';

	/// en: 'A4 Lower'
	String get step2Stat1Value => 'A4 Lower';

	/// en: 'Row'
	String get step2Stat2Label => 'Row';

	/// en: '12'
	String get step2Stat2Value => '12';

	/// en: 'Seats'
	String get step2Stat3Label => 'Seats';

	/// en: '18 · 19'
	String get step2Stat3Value => '18 · 19';

	/// en: 'SEE BEFORE YOU BOOK'
	String get step3Eyebrow => 'SEE BEFORE YOU BOOK';

	/// en: 'Know your view before you commit.'
	String get step3Title => 'Know your view\nbefore you commit.';

	/// en: 'Inspect actual section sightlines, field distance, and viewing angles before checking out.'
	String get step3Body => 'Inspect actual section sightlines, field distance, and viewing angles before checking out.';

	/// en: 'Sightline Preview · Sec A4'
	String get step3Badge => 'Sightline Preview · Sec A4';

	/// en: 'Unobstructed'
	String get step3Status => 'Unobstructed';

	/// en: 'Distance'
	String get step3Stat1Label => 'Distance';

	/// en: '42m to Pitch'
	String get step3Stat1Value => '42m to Pitch';

	/// en: 'Angle'
	String get step3Stat2Label => 'Angle';

	/// en: '18° Elevation'
	String get step3Stat2Value => '18° Elevation';

	/// en: 'Seat'
	String get step3Stat3Label => 'Seat';

	/// en: 'Row 12 · #18'
	String get step3Stat3Value => 'Row 12 · #18';
}

// Path: auth
class Translations$auth$en {
	Translations$auth$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Welcome back'
	String get loginTitle => 'Welcome back';

	/// en: 'Sign in to continue booking.'
	String get loginSubtitle => 'Sign in to continue booking.';

	/// en: 'Create your account'
	String get registerTitle => 'Create your account';

	/// en: 'Join Venuza in a few steps.'
	String get registerSubtitle => 'Join Venuza in a few steps.';

	/// en: 'Email'
	String get emailLabel => 'Email';

	/// en: 'Password'
	String get passwordLabel => 'Password';

	/// en: 'Phone number'
	String get phoneLabel => 'Phone number';

	/// en: 'Forgot password?'
	String get forgotPassword => 'Forgot password?';

	/// en: 'Sign in'
	String get signIn => 'Sign in';

	/// en: 'Sign up'
	String get signUp => 'Sign up';

	/// en: 'Create account'
	String get createAccount => 'Create account';

	/// en: 'Phone verification'
	String get otpTitle => 'Phone verification';

	/// en: 'Enter the 6-digit code we sent you.'
	String get otpSubtitle => 'Enter the 6-digit code we sent you.';

	/// en: 'Resend code'
	String get otpResend => 'Resend code';

	/// en: 'Reset password'
	String get forgotTitle => 'Reset password';

	/// en: 'Enter your account email or phone.'
	String get forgotIdentify => 'Enter your account email or phone.';

	/// en: 'Enter the verification code.'
	String get forgotCode => 'Enter the verification code.';

	/// en: 'Choose a new password.'
	String get forgotNewPassword => 'Choose a new password.';

	/// en: 'Your password has been updated.'
	String get forgotDone => 'Your password has been updated.';
}

// Path: location
class Translations$location$en {
	Translations$location$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Enable location'
	String get title => 'Enable location';

	/// en: 'We'll show events and venues near you.'
	String get subtitle => 'We\'ll show events and venues near you.';

	/// en: 'Or choose your city'
	String get selectCity => 'Or choose your city';

	/// en: 'Allow location'
	String get allowLocation => 'Allow location';

	/// en: 'Location access denied'
	String get deniedTitle => 'Location access denied';

	/// en: 'You can still browse by selecting a city.'
	String get deniedBody => 'You can still browse by selecting a city.';
}

// Path: home
class Translations$home$en {
	Translations$home$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Welcome to $name'
	String welcome({required Object name}) => 'Welcome to ${name}';

	/// en: 'Ticket booking foundation is ready.'
	String get foundationReady => 'Ticket booking foundation is ready.';

	/// en: 'Preview your seat view'
	String get sightlineBanner => 'Preview your seat view';

	/// en: 'Selling fast'
	String get sellingFast => 'Selling fast';
}

// Path: explore
class Translations$explore$en {
	Translations$explore$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Explore'
	String get title => 'Explore';

	/// en: 'Search events, venues, artists'
	String get searchHint => 'Search events, venues, artists';

	/// en: 'Recent searches'
	String get recentSearches => 'Recent searches';

	/// en: 'Filters'
	String get filters => 'Filters';

	/// en: 'Sort'
	String get sort => 'Sort';

	/// en: 'No events found'
	String get emptyTitle => 'No events found';

	/// en: 'Try a different search or clear filters.'
	String get emptyBody => 'Try a different search or clear filters.';

	/// en: 'Couldn't load events'
	String get errorTitle => 'Couldn\'t load events';

	/// en: 'Check your connection and try again.'
	String get errorBody => 'Check your connection and try again.';
}

// Path: favorites
class Translations$favorites$en {
	Translations$favorites$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Favorites'
	String get title => 'Favorites';

	/// en: 'No favorites yet'
	String get emptyTitle => 'No favorites yet';

	/// en: 'Save events you love to find them later.'
	String get emptyBody => 'Save events you love to find them later.';

	/// en: 'Remove favorite?'
	String get removeTitle => 'Remove favorite?';

	/// en: 'This event will be removed from your favorites.'
	String get removeBody => 'This event will be removed from your favorites.';

	/// en: 'Removed from favorites'
	String get removedToast => 'Removed from favorites';
}

// Path: tickets
class Translations$tickets$en {
	Translations$tickets$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'My Tickets'
	String get title => 'My Tickets';

	/// en: 'Upcoming'
	String get upcoming => 'Upcoming';

	/// en: 'Past'
	String get past => 'Past';

	/// en: 'Cancelled'
	String get cancelled => 'Cancelled';

	/// en: 'No upcoming tickets'
	String get emptyUpcoming => 'No upcoming tickets';

	/// en: 'Booking details'
	String get bookingDetails => 'Booking details';

	/// en: 'Cancellation policy'
	String get cancellationPolicy => 'Cancellation policy';

	/// en: 'Cancel booking'
	String get cancelBooking => 'Cancel booking';

	/// en: 'Confirm refund'
	String get confirmRefund => 'Confirm refund';

	/// en: 'Refund initiated'
	String get refundInitiated => 'Refund initiated';
}

// Path: profile
class Translations$profile$en {
	Translations$profile$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Profile'
	String get title => 'Profile';

	/// en: 'Settings'
	String get settings => 'Settings';

	/// en: 'Edit profile'
	String get editProfile => 'Edit profile';

	/// en: 'Notifications'
	String get notifications => 'Notifications';

	/// en: 'Help & support'
	String get help => 'Help & support';

	/// en: 'Legal'
	String get legal => 'Legal';

	/// en: 'Log out?'
	String get logoutConfirmTitle => 'Log out?';

	/// en: 'You'll need to sign in again to book tickets.'
	String get logoutConfirmBody => 'You\'ll need to sign in again to book tickets.';

	/// en: 'Delete account?'
	String get deleteAccountTitle => 'Delete account?';

	/// en: 'This action cannot be undone.'
	String get deleteAccountBody => 'This action cannot be undone.';
}

// Path: notifications
class Translations$notifications$en {
	Translations$notifications$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Notifications'
	String get title => 'Notifications';

	/// en: 'You're all caught up'
	String get emptyTitle => 'You\'re all caught up';

	/// en: 'New updates about your bookings will show up here.'
	String get emptyBody => 'New updates about your bookings will show up here.';

	/// en: 'Mark all as read'
	String get markAllRead => 'Mark all as read';
}

// Path: eventDetails
class Translations$eventDetails$en {
	Translations$eventDetails$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Event details'
	String get title => 'Event details';

	/// en: 'Select ticket tier'
	String get selectTier => 'Select ticket tier';

	/// en: 'From $price'
	String fromPrice({required Object price}) => 'From ${price}';

	/// en: 'View seats'
	String get viewSeats => 'View seats';

	/// en: 'Sightline preview'
	String get sightlinePreview => 'Sightline preview';

	/// en: 'SECTION PREVIEW · SEC A4'
	String get sectionPreviewLabel => 'SECTION PREVIEW · SEC A4';
}

// Path: seating
class Translations$seating$en {
	Translations$seating$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Select seats'
	String get title => 'Select seats';

	/// en: 'Zoom in'
	String get zoomIn => 'Zoom in';

	/// en: 'Zoom out'
	String get zoomOut => 'Zoom out';

	/// en: 'Reset view'
	String get resetView => 'Reset view';

	/// en: '$count selected'
	String selectedCount({required Object count}) => '${count} selected';

	/// en: 'Total'
	String get total => 'Total';

	/// en: 'Preview seat view'
	String get continueToPreview => 'Preview seat view';

	/// en: 'Confirm seat'
	String get confirmSeat => 'Confirm seat';

	/// en: 'Available'
	String get available => 'Available';

	/// en: 'Selected'
	String get selected => 'Selected';

	/// en: 'Occupied'
	String get occupied => 'Occupied';

	/// en: 'Reserved'
	String get reserved => 'Reserved';

	/// en: 'Premium'
	String get premium => 'Premium';

	/// en: 'Unavailable'
	String get unavailable => 'Unavailable';
}

// Path: seatView
class Translations$seatView$en {
	Translations$seatView$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Seat view preview'
	String get title => 'Seat view preview';

	/// en: 'Sec A4'
	String get sectionA4 => 'Sec A4';

	/// en: 'Corp Box B2'
	String get corpBoxB2 => 'Corp Box B2';

	/// en: 'SECTION PREVIEW · SEC A4'
	String get sectionPreviewLabel => 'SECTION PREVIEW · SEC A4';

	/// en: 'Pitch distance'
	String get pitchDistance => 'Pitch distance';

	/// en: 'Elevation angle'
	String get elevationAngle => 'Elevation angle';
}

// Path: booking
class Translations$booking$en {
	Translations$booking$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Booking summary'
	String get summaryTitle => 'Booking summary';

	/// en: 'Promo code'
	String get promoCode => 'Promo code';

	/// en: 'Apply'
	String get applyPromo => 'Apply';

	/// en: 'Subtotal'
	String get subtotal => 'Subtotal';

	/// en: 'Convenience fee'
	String get convenienceFee => 'Convenience fee';

	/// en: 'GST'
	String get gst => 'GST';

	/// en: 'Discount'
	String get discount => 'Discount';

	/// en: 'Total payable'
	String get totalPayable => 'Total payable';

	/// en: 'Proceed to pay'
	String get proceedToPay => 'Proceed to pay';
}

// Path: payment
class Translations$payment$en {
	Translations$payment$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Payment'
	String get title => 'Payment';

	/// en: 'UPI'
	String get upi => 'UPI';

	/// en: 'Card'
	String get card => 'Card';

	/// en: 'Netbanking'
	String get netbanking => 'Netbanking';

	/// en: 'Pay $amount'
	String payAmount({required Object amount}) => 'Pay ${amount}';

	/// en: 'Processing payment…'
	String get processing => 'Processing payment…';

	/// en: 'Payment pending'
	String get pending => 'Payment pending';

	/// en: 'Payment failed'
	String get failed => 'Payment failed';

	/// en: 'Retry payment'
	String get retryPayment => 'Retry payment';
}

// Path: confirmation
class Translations$confirmation$en {
	Translations$confirmation$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Booking confirmed'
	String get title => 'Booking confirmed';

	/// en: 'Booking ref'
	String get bookingRef => 'Booking ref';

	/// en: 'Add to calendar'
	String get addToCalendar => 'Add to calendar';

	/// en: 'Share'
	String get shareBooking => 'Share';

	/// en: 'View QR ticket'
	String get viewTicket => 'View QR ticket';
}

// Path: digitalTicket
class Translations$digitalTicket$en {
	Translations$digitalTicket$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Digital ticket'
	String get title => 'Digital ticket';

	/// en: 'Save offline'
	String get saveOffline => 'Save offline';

	/// en: 'Share pass'
	String get sharePass => 'Share pass';

	/// en: 'Gate'
	String get gate => 'Gate';

	/// en: 'Section'
	String get section => 'Section';

	/// en: 'Row'
	String get row => 'Row';

	/// en: 'Seat'
	String get seat => 'Seat';
}

// Path: status
class Translations$status$en {
	Translations$status$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Confirmed'
	String get confirmed => 'Confirmed';

	/// en: 'Refunded'
	String get refunded => 'Refunded';

	/// en: 'Cancelled'
	String get cancelled => 'Cancelled';

	/// en: 'Selling fast'
	String get sellingFast => 'Selling fast';

	/// en: 'Paid'
	String get paid => 'Paid';
}

/// The flat map containing all translations for locale <en>.
/// Only for edge cases! For simple maps, use the map function of this library.
///
/// The Dart AOT compiler has issues with very large switch statements,
/// so the map is split into smaller functions (512 entries each).
extension on Translations {
	dynamic _flatMapFunction(String path) {
		return switch (path) {
			'app.name' => 'Venuza',
			'app.tagline' => 'Book Your Seat. Experience Your View.',
			'nav.home' => 'Home',
			'nav.explore' => 'Explore',
			'nav.tickets' => 'My Tickets',
			'nav.favorites' => 'Favorites',
			'nav.profile' => 'Profile',
			'common.continueAction' => 'Continue',
			'common.skip' => 'Skip',
			'common.allow' => 'Allow',
			'common.cancel' => 'Cancel',
			'common.confirm' => 'Confirm',
			'common.retry' => 'Retry',
			'common.save' => 'Save',
			'common.share' => 'Share',
			'common.search' => 'Search',
			'common.close' => 'Close',
			'common.back' => 'Back',
			'common.done' => 'Done',
			'common.loading' => 'Loading…',
			'common.errorGeneric' => 'Something went wrong.',
			'common.offline' => 'You\'re offline.',
			'common.empty' => 'Nothing here yet.',
			'common.seeAll' => 'See all',
			'common.logout' => 'Log out',
			'common.delete' => 'Delete',
			'common.undo' => 'Undo',
			'common.pay' => 'Pay',
			'common.next' => 'Next',
			'common.getStarted' => 'Get started',
			'splash.title' => 'Venuza',
			'splash.badge' => '360° Sightline Engine',
			'splash.taglineLead' => 'Book Your Seat. ',
			'splash.taglineAccent' => 'Experience Your View.',
			'splash.version' => ({required Object version}) => 'v${version}',
			'splash.venueStadiums' => 'Stadiums',
			'splash.venueConcerts' => 'Concerts',
			'splash.venueCinema' => 'Cinema',
			'splash.venueStage' => 'Stage',
			'splash.loadingLabel' => 'PREPARING LIVE VENUES',
			'splash.loadingSemantics' => 'Loading venues',
			'splash.footer' => 'Curated live sports, concerts & cinema',
			'onboarding.stepLabel' => ({required Object current, required Object total}) => '${current} / ${total}',
			'onboarding.skip' => 'Skip',
			'onboarding.next' => 'Next',
			'onboarding.getStarted' => 'Get Started',
			'onboarding.autoSwipeHint' => 'Auto-swiping · Swipe or tap',
			'onboarding.manualSwipeHint' => 'Swipe or tap',
			'onboarding.finalPageHint' => 'Swipe to review',
			'onboarding.progressLabel' => ({required Object current, required Object total}) => 'Step ${current} of ${total}',
			'onboarding.step1Eyebrow' => 'DISCOVER LIVE',
			'onboarding.step1Title' => 'Find the night\nyou want to see.',
			'onboarding.step1Body' => 'Browse stadiums, concerts, cinema, and stage events near you.',
			'onboarding.step1Badge' => 'Live Tonight · Arena',
			'onboarding.step1Status' => 'Doors Open',
			'onboarding.step1Stat1Label' => 'Venue',
			'onboarding.step1Stat1Value' => 'City Arena',
			'onboarding.step1Stat2Label' => 'Start',
			'onboarding.step1Stat2Value' => '7:30 PM',
			'onboarding.step1Stat3Label' => 'From',
			'onboarding.step1Stat3Value' => '₹1,499',
			'onboarding.step2Eyebrow' => 'CHOOSE YOUR SEAT',
			'onboarding.step2Title' => 'Lock the section\nthat fits you.',
			'onboarding.step2Body' => 'Compare rows, prices, and sightlines before you book.',
			'onboarding.step2Badge' => 'Seat Map · Sec A4',
			'onboarding.step2Status' => 'Available',
			'onboarding.step2Stat1Label' => 'Section',
			'onboarding.step2Stat1Value' => 'A4 Lower',
			'onboarding.step2Stat2Label' => 'Row',
			'onboarding.step2Stat2Value' => '12',
			'onboarding.step2Stat3Label' => 'Seats',
			'onboarding.step2Stat3Value' => '18 · 19',
			'onboarding.step3Eyebrow' => 'SEE BEFORE YOU BOOK',
			'onboarding.step3Title' => 'Know your view\nbefore you commit.',
			'onboarding.step3Body' => 'Inspect actual section sightlines, field distance, and viewing angles before checking out.',
			'onboarding.step3Badge' => 'Sightline Preview · Sec A4',
			'onboarding.step3Status' => 'Unobstructed',
			'onboarding.step3Stat1Label' => 'Distance',
			'onboarding.step3Stat1Value' => '42m to Pitch',
			'onboarding.step3Stat2Label' => 'Angle',
			'onboarding.step3Stat2Value' => '18° Elevation',
			'onboarding.step3Stat3Label' => 'Seat',
			'onboarding.step3Stat3Value' => 'Row 12 · #18',
			'auth.loginTitle' => 'Welcome back',
			'auth.loginSubtitle' => 'Sign in to continue booking.',
			'auth.registerTitle' => 'Create your account',
			'auth.registerSubtitle' => 'Join Venuza in a few steps.',
			'auth.emailLabel' => 'Email',
			'auth.passwordLabel' => 'Password',
			'auth.phoneLabel' => 'Phone number',
			'auth.forgotPassword' => 'Forgot password?',
			'auth.signIn' => 'Sign in',
			'auth.signUp' => 'Sign up',
			'auth.createAccount' => 'Create account',
			'auth.otpTitle' => 'Phone verification',
			'auth.otpSubtitle' => 'Enter the 6-digit code we sent you.',
			'auth.otpResend' => 'Resend code',
			'auth.forgotTitle' => 'Reset password',
			'auth.forgotIdentify' => 'Enter your account email or phone.',
			'auth.forgotCode' => 'Enter the verification code.',
			'auth.forgotNewPassword' => 'Choose a new password.',
			'auth.forgotDone' => 'Your password has been updated.',
			'location.title' => 'Enable location',
			'location.subtitle' => 'We\'ll show events and venues near you.',
			'location.selectCity' => 'Or choose your city',
			'location.allowLocation' => 'Allow location',
			'location.deniedTitle' => 'Location access denied',
			'location.deniedBody' => 'You can still browse by selecting a city.',
			'home.welcome' => ({required Object name}) => 'Welcome to ${name}',
			'home.foundationReady' => 'Ticket booking foundation is ready.',
			'home.sightlineBanner' => 'Preview your seat view',
			'home.sellingFast' => 'Selling fast',
			'explore.title' => 'Explore',
			'explore.searchHint' => 'Search events, venues, artists',
			'explore.recentSearches' => 'Recent searches',
			'explore.filters' => 'Filters',
			'explore.sort' => 'Sort',
			'explore.emptyTitle' => 'No events found',
			'explore.emptyBody' => 'Try a different search or clear filters.',
			'explore.errorTitle' => 'Couldn\'t load events',
			'explore.errorBody' => 'Check your connection and try again.',
			'favorites.title' => 'Favorites',
			'favorites.emptyTitle' => 'No favorites yet',
			'favorites.emptyBody' => 'Save events you love to find them later.',
			'favorites.removeTitle' => 'Remove favorite?',
			'favorites.removeBody' => 'This event will be removed from your favorites.',
			'favorites.removedToast' => 'Removed from favorites',
			'tickets.title' => 'My Tickets',
			'tickets.upcoming' => 'Upcoming',
			'tickets.past' => 'Past',
			'tickets.cancelled' => 'Cancelled',
			'tickets.emptyUpcoming' => 'No upcoming tickets',
			'tickets.bookingDetails' => 'Booking details',
			'tickets.cancellationPolicy' => 'Cancellation policy',
			'tickets.cancelBooking' => 'Cancel booking',
			'tickets.confirmRefund' => 'Confirm refund',
			'tickets.refundInitiated' => 'Refund initiated',
			'profile.title' => 'Profile',
			'profile.settings' => 'Settings',
			'profile.editProfile' => 'Edit profile',
			'profile.notifications' => 'Notifications',
			'profile.help' => 'Help & support',
			'profile.legal' => 'Legal',
			'profile.logoutConfirmTitle' => 'Log out?',
			'profile.logoutConfirmBody' => 'You\'ll need to sign in again to book tickets.',
			'profile.deleteAccountTitle' => 'Delete account?',
			'profile.deleteAccountBody' => 'This action cannot be undone.',
			'notifications.title' => 'Notifications',
			'notifications.emptyTitle' => 'You\'re all caught up',
			'notifications.emptyBody' => 'New updates about your bookings will show up here.',
			'notifications.markAllRead' => 'Mark all as read',
			'eventDetails.title' => 'Event details',
			'eventDetails.selectTier' => 'Select ticket tier',
			'eventDetails.fromPrice' => ({required Object price}) => 'From ${price}',
			'eventDetails.viewSeats' => 'View seats',
			'eventDetails.sightlinePreview' => 'Sightline preview',
			'eventDetails.sectionPreviewLabel' => 'SECTION PREVIEW · SEC A4',
			'seating.title' => 'Select seats',
			'seating.zoomIn' => 'Zoom in',
			'seating.zoomOut' => 'Zoom out',
			'seating.resetView' => 'Reset view',
			'seating.selectedCount' => ({required Object count}) => '${count} selected',
			'seating.total' => 'Total',
			'seating.continueToPreview' => 'Preview seat view',
			'seating.confirmSeat' => 'Confirm seat',
			'seating.available' => 'Available',
			'seating.selected' => 'Selected',
			'seating.occupied' => 'Occupied',
			'seating.reserved' => 'Reserved',
			'seating.premium' => 'Premium',
			'seating.unavailable' => 'Unavailable',
			'seatView.title' => 'Seat view preview',
			'seatView.sectionA4' => 'Sec A4',
			'seatView.corpBoxB2' => 'Corp Box B2',
			'seatView.sectionPreviewLabel' => 'SECTION PREVIEW · SEC A4',
			'seatView.pitchDistance' => 'Pitch distance',
			'seatView.elevationAngle' => 'Elevation angle',
			'booking.summaryTitle' => 'Booking summary',
			'booking.promoCode' => 'Promo code',
			'booking.applyPromo' => 'Apply',
			'booking.subtotal' => 'Subtotal',
			'booking.convenienceFee' => 'Convenience fee',
			'booking.gst' => 'GST',
			'booking.discount' => 'Discount',
			'booking.totalPayable' => 'Total payable',
			'booking.proceedToPay' => 'Proceed to pay',
			'payment.title' => 'Payment',
			'payment.upi' => 'UPI',
			'payment.card' => 'Card',
			'payment.netbanking' => 'Netbanking',
			'payment.payAmount' => ({required Object amount}) => 'Pay ${amount}',
			'payment.processing' => 'Processing payment…',
			'payment.pending' => 'Payment pending',
			'payment.failed' => 'Payment failed',
			'payment.retryPayment' => 'Retry payment',
			'confirmation.title' => 'Booking confirmed',
			'confirmation.bookingRef' => 'Booking ref',
			'confirmation.addToCalendar' => 'Add to calendar',
			'confirmation.shareBooking' => 'Share',
			'confirmation.viewTicket' => 'View QR ticket',
			'digitalTicket.title' => 'Digital ticket',
			'digitalTicket.saveOffline' => 'Save offline',
			'digitalTicket.sharePass' => 'Share pass',
			'digitalTicket.gate' => 'Gate',
			'digitalTicket.section' => 'Section',
			'digitalTicket.row' => 'Row',
			'digitalTicket.seat' => 'Seat',
			'status.confirmed' => 'Confirmed',
			'status.refunded' => 'Refunded',
			'status.cancelled' => 'Cancelled',
			'status.sellingFast' => 'Selling fast',
			'status.paid' => 'Paid',
			_ => null,
		};
	}
}
