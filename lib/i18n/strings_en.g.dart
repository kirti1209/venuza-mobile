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

	/// en: 'VENUZA PASS ACCESS'
	String get passAccess => 'VENUZA PASS ACCESS';

	/// en: 'Welcome back'
	String get loginTitle => 'Welcome back';

	/// en: 'Sign in for passes, seat views & saved venues.'
	String get loginSubtitle => 'Sign in for passes, seat views & saved venues.';

	/// en: 'Email or Phone Number'
	String get identifierLabel => 'Email or Phone Number';

	/// en: 'you@example.com or +91...'
	String get identifierHint => 'you@example.com or +91...';

	/// en: 'Email Address'
	String get emailLabel => 'Email Address';

	/// en: 'you@example.com'
	String get emailHint => 'you@example.com';

	/// en: 'Password'
	String get passwordLabel => 'Password';

	/// en: 'Enter password'
	String get passwordHint => 'Enter password';

	/// en: 'Minimum 8 characters'
	String get passwordMinHint => 'Minimum 8 characters';

	/// en: 'Confirm Password'
	String get confirmPasswordLabel => 'Confirm Password';

	/// en: 'Re-enter password'
	String get confirmPasswordHint => 'Re-enter password';

	/// en: 'Mobile Number'
	String get phoneLabel => 'Mobile Number';

	/// en: '+91 98450 12345'
	String get phoneHint => '+91 98450 12345';

	/// en: 'Full Name'
	String get fullNameLabel => 'Full Name';

	/// en: 'Enter your full name'
	String get fullNameHint => 'Enter your full name';

	/// en: 'Forgot password?'
	String get forgotPassword => 'Forgot password?';

	/// en: 'Continue'
	String get continueAction => 'Continue';

	/// en: 'OR CONTINUE WITH'
	String get orContinueWith => 'OR CONTINUE WITH';

	/// en: 'Google'
	String get google => 'Google';

	/// en: 'Apple'
	String get apple => 'Apple';

	/// en: 'New to Venuza?'
	String get newToVenuza => 'New to Venuza?';

	/// en: 'Create Account'
	String get createAccount => 'Create Account';

	/// en: 'Already have an account?'
	String get alreadyHaveAccount => 'Already have an account?';

	/// en: 'Sign In'
	String get signIn => 'Sign In';

	/// en: 'Create your account'
	String get registerTitle => 'Create your account';

	/// en: 'Save favorite venues, lock seats, and store QR passes.'
	String get registerSubtitle => 'Save favorite venues, lock seats, and store QR passes.';

	/// en: 'STEP $current OF $total'
	String stepLabel({required Object current, required Object total}) => 'STEP ${current} OF ${total}';

	/// en: 'I agree to Venuza's '
	String get termsPrefix => 'I agree to Venuza\'s ';

	/// en: 'Terms of Service'
	String get termsOfService => 'Terms of Service';

	/// en: ' and '
	String get termsAnd => ' and ';

	/// en: 'Privacy Policy'
	String get privacyPolicy => 'Privacy Policy';

	/// en: '.'
	String get termsSuffix => '.';

	/// en: 'Weak · Use 8+ characters, 1 uppercase, and 1 number'
	String get passwordWeak => 'Weak · Use 8+ characters, 1 uppercase, and 1 number';

	/// en: 'Medium · Add 1 uppercase and 1 number'
	String get passwordMedium => 'Medium · Add 1 uppercase and 1 number';

	/// en: 'Strong · 8+ characters, 1 uppercase, and 1 number'
	String get passwordStrong => 'Strong · 8+ characters, 1 uppercase, and 1 number';

	/// en: 'STEP 2 OF 2 · SMS SECURITY'
	String get otpEyebrow => 'STEP 2 OF 2 · SMS SECURITY';

	/// en: 'Verify your mobile'
	String get otpTitle => 'Verify your mobile';

	/// en: 'We sent a 6-digit verification code to '
	String get otpSubtitleLead => 'We sent a 6-digit verification code to ';

	/// en: '.'
	String get otpSubtitleTail => '.';

	/// en: 'Enter 6-digit OTP'
	String get otpLabel => 'Enter 6-digit OTP';

	/// en: 'OTP digit $index'
	String otpDigitLabel({required Object index}) => 'OTP digit ${index}';

	/// en: 'Didn't receive the code?'
	String get otpDidNotReceive => 'Didn\'t receive the code?';

	/// en: 'Resend code'
	String get otpResend => 'Resend code';

	/// en: 'Resend in $time'
	String otpResendIn({required Object time}) => 'Resend in ${time}';

	/// en: 'Verify & Create Account'
	String get otpVerify => 'Verify & Create Account';

	/// en: 'Account Verified'
	String get otpVerifiedTitle => 'Account Verified';

	/// en: 'Your mobile number is confirmed. Next, set your city to discover nearby venues.'
	String get otpVerifiedBody => 'Your mobile number is confirmed. Next, set your city to discover nearby venues.';

	/// en: 'Continue to Venuza'
	String get otpContinue => 'Continue to Venuza';

	/// en: 'Re-enter your password to finish creating your account after restarting the app.'
	String get otpPasswordHint => 'Re-enter your password to finish creating your account after restarting the app.';

	/// en: 'Country code'
	String get countryCodeLabel => 'Country code';

	/// en: 'Mobile number'
	String get mobileNumberLabel => 'Mobile number';

	/// en: 'Google and Apple sign-in are not available yet.'
	String get socialUnavailable => 'Google and Apple sign-in are not available yet.';

	/// en: 'Preparing verification…'
	String get loadingOtp => 'Preparing verification…';

	/// en: '+91 IN'
	String get countryIn => '+91 IN';

	/// en: '+1 US'
	String get countryUs => '+1 US';

	/// en: '+44 UK'
	String get countryUk => '+44 UK';

	/// en: 'Reset your password'
	String get forgotTitle => 'Reset your password';

	/// en: 'Enter your registered email or mobile number to receive a recovery code.'
	String get forgotIdentify => 'Enter your registered email or mobile number to receive a recovery code.';

	/// en: 'Send Recovery Code'
	String get sendRecoveryCode => 'Send Recovery Code';

	/// en: 'Enter recovery code'
	String get forgotCodeTitle => 'Enter recovery code';

	/// en: 'Enter the 6-digit code sent to $identifier.'
	String forgotCodeBody({required Object identifier}) => 'Enter the 6-digit code sent to ${identifier}.';

	/// en: 'Recovery code'
	String get recoveryCodeLabel => 'Recovery code';

	/// en: 'Verify Code'
	String get verifyCode => 'Verify Code';

	/// en: 'Create new password'
	String get forgotNewPasswordTitle => 'Create new password';

	/// en: 'Choose a strong password with at least 8 characters.'
	String get forgotNewPasswordBody => 'Choose a strong password with at least 8 characters.';

	/// en: 'New Password'
	String get newPasswordLabel => 'New Password';

	/// en: 'Confirm New Password'
	String get confirmNewPasswordLabel => 'Confirm New Password';

	/// en: 'Update Password'
	String get updatePassword => 'Update Password';

	/// en: 'Password Updated'
	String get forgotDoneTitle => 'Password Updated';

	/// en: 'You can now sign in with your new password.'
	String get forgotDoneBody => 'You can now sign in with your new password.';

	/// en: 'Back to Login'
	String get backToLogin => 'Back to Login';

	/// en: '1. Find'
	String get recoveryStepFind => '1. Find';

	/// en: '2. Code'
	String get recoveryStepCode => '2. Code';

	/// en: '3. New'
	String get recoveryStepNew => '3. New';

	/// en: '4. Done'
	String get recoveryStepDone => '4. Done';

	/// en: 'Toggle password visibility'
	String get togglePasswordVisibility => 'Toggle password visibility';

	/// en: 'Back to login'
	String get backToLoginSemantics => 'Back to login';

	/// en: 'Back to registration'
	String get backToRegisterSemantics => 'Back to registration';

	/// en: 'Incorrect email or password. Check your credentials and try again.'
	String get invalidCredentials => 'Incorrect email or password. Check your credentials and try again.';

	/// en: 'Invalid or expired OTP. Request a new code and try again.'
	String get invalidOtp => 'Invalid or expired OTP. Request a new code and try again.';

	/// en: 'Invalid or expired recovery code. Request a new code and try again.'
	String get invalidRecoveryCode => 'Invalid or expired recovery code. Request a new code and try again.';

	/// en: 'Enter your email or phone number.'
	String get identifierRequired => 'Enter your email or phone number.';

	/// en: 'Enter a valid email or phone number.'
	String get identifierInvalid => 'Enter a valid email or phone number.';

	/// en: 'Enter your password.'
	String get passwordRequired => 'Enter your password.';

	/// en: 'Enter your full name.'
	String get fullNameRequired => 'Enter your full name.';

	/// en: 'Enter your full name.'
	String get fullNameInvalid => 'Enter your full name.';

	/// en: 'Enter your email address.'
	String get emailRequired => 'Enter your email address.';

	/// en: 'Enter a valid email address.'
	String get emailInvalid => 'Enter a valid email address.';

	/// en: 'Enter your mobile number.'
	String get phoneRequired => 'Enter your mobile number.';

	/// en: 'Enter a valid mobile number.'
	String get phoneInvalid => 'Enter a valid mobile number.';

	/// en: 'Use at least 8 characters, 1 uppercase letter, and 1 number.'
	String get passwordInvalid => 'Use at least 8 characters, 1 uppercase letter, and 1 number.';

	/// en: 'Re-enter your password.'
	String get confirmPasswordRequired => 'Re-enter your password.';

	/// en: 'Passwords do not match.'
	String get confirmPasswordMismatch => 'Passwords do not match.';

	/// en: 'Agree to the Terms of Service and Privacy Policy to continue.'
	String get termsRequired => 'Agree to the Terms of Service and Privacy Policy to continue.';

	/// en: 'Enter the 6-digit OTP.'
	String get otpRequired => 'Enter the 6-digit OTP.';

	/// en: 'Enter the 6-digit OTP.'
	String get otpInvalid => 'Enter the 6-digit OTP.';

	/// en: 'Enter the 6-digit recovery code.'
	String get recoveryCodeRequired => 'Enter the 6-digit recovery code.';

	/// en: 'Enter the 6-digit recovery code.'
	String get recoveryCodeInvalid => 'Enter the 6-digit recovery code.';

	/// en: 'An account already exists for this email or phone.'
	String get accountExists => 'An account already exists for this email or phone.';

	/// en: 'No account matches that email or phone number.'
	String get accountNotFound => 'No account matches that email or phone number.';

	/// en: 'This feature is not available yet.'
	String get featureUnavailable => 'This feature is not available yet.';
}

// Path: location
class Translations$location$en {
	Translations$location$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Find venues near you'
	String get title => 'Find venues near you';

	/// en: 'Enable location to see nearby stadiums, concerts, and cinema showtimes—or pick your city below.'
	String get subtitle => 'Enable location to see nearby stadiums, concerts, and cinema showtimes—or pick your city below.';

	/// en: 'OR CHOOSE CITY MANUALLY'
	String get selectCity => 'OR CHOOSE CITY MANUALLY';

	/// en: 'Allow Location Access'
	String get allowLocation => 'Allow Location Access';

	/// en: 'Skip for now'
	String get skip => 'Skip for now';

	/// en: 'Location access denied'
	String get deniedTitle => 'Location access denied';

	/// en: 'No problem—select your city manually below to continue browsing Venuza.'
	String get deniedBody => 'No problem—select your city manually below to continue browsing Venuza.';

	/// en: 'Location access is turned off'
	String get permanentlyDeniedTitle => 'Location access is turned off';

	/// en: 'Enable location for Venuza in system settings, or choose a city manually below.'
	String get permanentlyDeniedBody => 'Enable location for Venuza in system settings, or choose a city manually below.';

	/// en: 'Open Settings'
	String get openSettings => 'Open Settings';

	/// en: 'Bengaluru'
	String get cityBengaluru => 'Bengaluru';

	/// en: 'Mumbai'
	String get cityMumbai => 'Mumbai';

	/// en: 'Delhi NCR'
	String get cityDelhiNcr => 'Delhi NCR';

	/// en: '$city selected'
	String citySelectedSemantics({required Object city}) => '${city} selected';

	/// en: '$city'
	String cityUnselectedSemantics({required Object city}) => '${city}';

	/// en: '$count venues'
	String venuesCount({required Object count}) => '${count} venues';

	/// en: 'Stadium'
	String get pinStadium => 'Stadium';

	/// en: 'IMAX'
	String get pinImax => 'IMAX';

	/// en: 'Sign out and return to login'
	String get backSemantics => 'Sign out and return to login';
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

	/// en: 'Log out'
	String get logout => 'Log out';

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
			'auth.passAccess' => 'VENUZA PASS ACCESS',
			'auth.loginTitle' => 'Welcome back',
			'auth.loginSubtitle' => 'Sign in for passes, seat views & saved venues.',
			'auth.identifierLabel' => 'Email or Phone Number',
			'auth.identifierHint' => 'you@example.com or +91...',
			'auth.emailLabel' => 'Email Address',
			'auth.emailHint' => 'you@example.com',
			'auth.passwordLabel' => 'Password',
			'auth.passwordHint' => 'Enter password',
			'auth.passwordMinHint' => 'Minimum 8 characters',
			'auth.confirmPasswordLabel' => 'Confirm Password',
			'auth.confirmPasswordHint' => 'Re-enter password',
			'auth.phoneLabel' => 'Mobile Number',
			'auth.phoneHint' => '+91 98450 12345',
			'auth.fullNameLabel' => 'Full Name',
			'auth.fullNameHint' => 'Enter your full name',
			'auth.forgotPassword' => 'Forgot password?',
			'auth.continueAction' => 'Continue',
			'auth.orContinueWith' => 'OR CONTINUE WITH',
			'auth.google' => 'Google',
			'auth.apple' => 'Apple',
			'auth.newToVenuza' => 'New to Venuza?',
			'auth.createAccount' => 'Create Account',
			'auth.alreadyHaveAccount' => 'Already have an account?',
			'auth.signIn' => 'Sign In',
			'auth.registerTitle' => 'Create your account',
			'auth.registerSubtitle' => 'Save favorite venues, lock seats, and store QR passes.',
			'auth.stepLabel' => ({required Object current, required Object total}) => 'STEP ${current} OF ${total}',
			'auth.termsPrefix' => 'I agree to Venuza\'s ',
			'auth.termsOfService' => 'Terms of Service',
			'auth.termsAnd' => ' and ',
			'auth.privacyPolicy' => 'Privacy Policy',
			'auth.termsSuffix' => '.',
			'auth.passwordWeak' => 'Weak · Use 8+ characters, 1 uppercase, and 1 number',
			'auth.passwordMedium' => 'Medium · Add 1 uppercase and 1 number',
			'auth.passwordStrong' => 'Strong · 8+ characters, 1 uppercase, and 1 number',
			'auth.otpEyebrow' => 'STEP 2 OF 2 · SMS SECURITY',
			'auth.otpTitle' => 'Verify your mobile',
			'auth.otpSubtitleLead' => 'We sent a 6-digit verification code to ',
			'auth.otpSubtitleTail' => '.',
			'auth.otpLabel' => 'Enter 6-digit OTP',
			'auth.otpDigitLabel' => ({required Object index}) => 'OTP digit ${index}',
			'auth.otpDidNotReceive' => 'Didn\'t receive the code?',
			'auth.otpResend' => 'Resend code',
			'auth.otpResendIn' => ({required Object time}) => 'Resend in ${time}',
			'auth.otpVerify' => 'Verify & Create Account',
			'auth.otpVerifiedTitle' => 'Account Verified',
			'auth.otpVerifiedBody' => 'Your mobile number is confirmed. Next, set your city to discover nearby venues.',
			'auth.otpContinue' => 'Continue to Venuza',
			'auth.otpPasswordHint' => 'Re-enter your password to finish creating your account after restarting the app.',
			'auth.countryCodeLabel' => 'Country code',
			'auth.mobileNumberLabel' => 'Mobile number',
			'auth.socialUnavailable' => 'Google and Apple sign-in are not available yet.',
			'auth.loadingOtp' => 'Preparing verification…',
			'auth.countryIn' => '+91 IN',
			'auth.countryUs' => '+1 US',
			'auth.countryUk' => '+44 UK',
			'auth.forgotTitle' => 'Reset your password',
			'auth.forgotIdentify' => 'Enter your registered email or mobile number to receive a recovery code.',
			'auth.sendRecoveryCode' => 'Send Recovery Code',
			'auth.forgotCodeTitle' => 'Enter recovery code',
			'auth.forgotCodeBody' => ({required Object identifier}) => 'Enter the 6-digit code sent to ${identifier}.',
			'auth.recoveryCodeLabel' => 'Recovery code',
			'auth.verifyCode' => 'Verify Code',
			'auth.forgotNewPasswordTitle' => 'Create new password',
			'auth.forgotNewPasswordBody' => 'Choose a strong password with at least 8 characters.',
			'auth.newPasswordLabel' => 'New Password',
			'auth.confirmNewPasswordLabel' => 'Confirm New Password',
			'auth.updatePassword' => 'Update Password',
			'auth.forgotDoneTitle' => 'Password Updated',
			'auth.forgotDoneBody' => 'You can now sign in with your new password.',
			'auth.backToLogin' => 'Back to Login',
			'auth.recoveryStepFind' => '1. Find',
			'auth.recoveryStepCode' => '2. Code',
			'auth.recoveryStepNew' => '3. New',
			'auth.recoveryStepDone' => '4. Done',
			'auth.togglePasswordVisibility' => 'Toggle password visibility',
			'auth.backToLoginSemantics' => 'Back to login',
			'auth.backToRegisterSemantics' => 'Back to registration',
			'auth.invalidCredentials' => 'Incorrect email or password. Check your credentials and try again.',
			'auth.invalidOtp' => 'Invalid or expired OTP. Request a new code and try again.',
			'auth.invalidRecoveryCode' => 'Invalid or expired recovery code. Request a new code and try again.',
			'auth.identifierRequired' => 'Enter your email or phone number.',
			'auth.identifierInvalid' => 'Enter a valid email or phone number.',
			'auth.passwordRequired' => 'Enter your password.',
			'auth.fullNameRequired' => 'Enter your full name.',
			'auth.fullNameInvalid' => 'Enter your full name.',
			'auth.emailRequired' => 'Enter your email address.',
			'auth.emailInvalid' => 'Enter a valid email address.',
			'auth.phoneRequired' => 'Enter your mobile number.',
			'auth.phoneInvalid' => 'Enter a valid mobile number.',
			'auth.passwordInvalid' => 'Use at least 8 characters, 1 uppercase letter, and 1 number.',
			'auth.confirmPasswordRequired' => 'Re-enter your password.',
			'auth.confirmPasswordMismatch' => 'Passwords do not match.',
			'auth.termsRequired' => 'Agree to the Terms of Service and Privacy Policy to continue.',
			'auth.otpRequired' => 'Enter the 6-digit OTP.',
			'auth.otpInvalid' => 'Enter the 6-digit OTP.',
			'auth.recoveryCodeRequired' => 'Enter the 6-digit recovery code.',
			'auth.recoveryCodeInvalid' => 'Enter the 6-digit recovery code.',
			'auth.accountExists' => 'An account already exists for this email or phone.',
			'auth.accountNotFound' => 'No account matches that email or phone number.',
			'auth.featureUnavailable' => 'This feature is not available yet.',
			'location.title' => 'Find venues near you',
			'location.subtitle' => 'Enable location to see nearby stadiums, concerts, and cinema showtimes—or pick your city below.',
			'location.selectCity' => 'OR CHOOSE CITY MANUALLY',
			'location.allowLocation' => 'Allow Location Access',
			'location.skip' => 'Skip for now',
			'location.deniedTitle' => 'Location access denied',
			'location.deniedBody' => 'No problem—select your city manually below to continue browsing Venuza.',
			'location.permanentlyDeniedTitle' => 'Location access is turned off',
			'location.permanentlyDeniedBody' => 'Enable location for Venuza in system settings, or choose a city manually below.',
			'location.openSettings' => 'Open Settings',
			'location.cityBengaluru' => 'Bengaluru',
			'location.cityMumbai' => 'Mumbai',
			'location.cityDelhiNcr' => 'Delhi NCR',
			'location.citySelectedSemantics' => ({required Object city}) => '${city} selected',
			'location.cityUnselectedSemantics' => ({required Object city}) => '${city}',
			'location.venuesCount' => ({required Object count}) => '${count} venues',
			'location.pinStadium' => 'Stadium',
			'location.pinImax' => 'IMAX',
			'location.backSemantics' => 'Sign out and return to login',
			'home.welcome' => ({required Object name}) => 'Welcome to ${name}',
			'home.foundationReady' => 'Ticket booking foundation is ready.',
			'home.logout' => 'Log out',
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
