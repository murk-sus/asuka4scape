#import "HomeVC.h"
#import "SettingsVC.h"
#import "CreditsVC.h"
#import "GestaltVC.h"
#import "ExploitChain.h"
#import "BQCore.h"
#import "BQUI.h"

@interface HomeVC ()
@property (nonatomic, strong) UILabel *titleLabel;
@property (nonatomic, strong) UILabel *subtitleLabel;
@property (nonatomic, strong) UIView *menuCard;
@property (nonatomic, strong) UIButton *exploitButton;
@property (nonatomic, strong) UILabel *statusLabel;
@property (nonatomic, strong) UIView *overlayDim;
@property (nonatomic, strong) UIView *logCard;
@property (nonatomic, strong) UILabel *overlayTitle;
@property (nonatomic, strong) UIStackView *stepsStack;
@property (nonatomic, strong) UITextView *logView;
@property (nonatomic, strong) NSMutableArray<UILabel *> *stepLabels;
@property (nonatomic, assign) BOOL running;
@end

@implementation HomeVC

- (void)viewDidLoad {
    [super viewDidLoad];
    self.view.backgroundColor = [UIColor colorWithRed:0.08 green:0.05 blue:0.04 alpha:1];
    self.navigationController.navigationBarHidden = YES;
    self.stepLabels = [NSMutableArray array];

    self.titleLabel = [UILabel new];
    self.titleLabel.text = @"asuka4scape";
    self.titleLabel.font = [UIFont systemFontOfSize:34 weight:UIFontWeightBold];
    self.titleLabel.textColor = UIColor.whiteColor;
    self.titleLabel.textAlignment = NSTextAlignmentCenter;
    self.titleLabel.translatesAutoresizingMaskIntoConstraints = NO;
    [self.view addSubview:self.titleLabel];

    self.subtitleLabel = [UILabel new];
    self.subtitleLabel.text = @"iOS 26.6 - 27.2 (arm64e)\nby Murk, merybist and mak5er";
    self.subtitleLabel.font = [UIFont systemFontOfSize:13 weight:UIFontWeightMedium];
    self.subtitleLabel.textColor = [UIColor colorWithRed:1 green:0.55 blue:0.15 alpha:1];
    self.subtitleLabel.textAlignment = NSTextAlignmentCenter;
    self.subtitleLabel.numberOfLines = 2;
    self.subtitleLabel.translatesAutoresizingMaskIntoConstraints = NO;
    [self.view addSubview:self.subtitleLabel];

    self.menuCard = [UIView new];
    self.menuCard.backgroundColor = [[UIColor colorWithRed:0.12 green:0.08 blue:0.06 alpha:1] colorWithAlphaComponent:0.85];
    self.menuCard.layer.cornerRadius = 16;
    self.menuCard.translatesAutoresizingMaskIntoConstraints = NO;
    [self.view addSubview:self.menuCard];

    UIStackView *stack = [UIStackView new];
    stack.axis = UILayoutConstraintAxisVertical;
    stack.translatesAutoresizingMaskIntoConstraints = NO;
    [self.menuCard addSubview:stack];

    NSArray *items = @[
        @[ @"Settings", @"openSettings" ],
        @[ @"MobileGestalt", @"openGestalt" ],
        @[ @"Credits", @"openCredits" ],
    ];
    for (NSArray *it in items) {
        UIButton *b = [UIButton buttonWithType:UIButtonTypeSystem];
        [b setTitle:it[0] forState:UIControlStateNormal];
        [b setTitleColor:UIColor.whiteColor forState:UIControlStateNormal];
        b.contentHorizontalAlignment = UIControlContentHorizontalAlignmentLeft;
        b.contentEdgeInsets = UIEdgeInsetsMake(14, 16, 14, 16);
        [b addTarget:self action:NSSelectorFromString(it[1]) forControlEvents:UIControlEventTouchUpInside];
        [stack addArrangedSubview:b];
    }

    self.exploitButton = [UIButton buttonWithType:UIButtonTypeSystem];
    [self.exploitButton setTitle:@"Exploit" forState:UIControlStateNormal];
    self.exploitButton.titleLabel.font = [UIFont systemFontOfSize:18 weight:UIFontWeightBold];
    [self.exploitButton setTitleColor:UIColor.whiteColor forState:UIControlStateNormal];
    self.exploitButton.backgroundColor = [UIColor colorWithRed:0.95 green:0.35 blue:0.08 alpha:1];
    self.exploitButton.layer.cornerRadius = 14;
    self.exploitButton.translatesAutoresizingMaskIntoConstraints = NO;
    [self.exploitButton addTarget:self action:@selector(runExploit) forControlEvents:UIControlEventTouchUpInside];
    [self.view addSubview:self.exploitButton];

    self.statusLabel = [UILabel new];
    self.statusLabel.text = @"Environment inactive - dev mode";
    self.statusLabel.font = [UIFont systemFontOfSize:12 weight:UIFontWeightMedium];
    self.statusLabel.textColor = [UIColor colorWithWhite:0.65 alpha:1];
    self.statusLabel.textAlignment = NSTextAlignmentCenter;
    self.statusLabel.translatesAutoresizingMaskIntoConstraints = NO;
    [self.view addSubview:self.statusLabel];

    [self buildOverlay];

    UILayoutGuide *g = self.view.safeAreaLayoutGuide;
    [NSLayoutConstraint activateConstraints:@[
        [self.titleLabel.topAnchor constraintEqualToAnchor:g.topAnchor constant:28],
        [self.titleLabel.leadingAnchor constraintEqualToAnchor:self.view.leadingAnchor constant:20],
        [self.titleLabel.trailingAnchor constraintEqualToAnchor:self.view.trailingAnchor constant:-20],
        [self.subtitleLabel.topAnchor constraintEqualToAnchor:self.titleLabel.bottomAnchor constant:6],
        [self.subtitleLabel.leadingAnchor constraintEqualToAnchor:self.titleLabel.leadingAnchor],
        [self.subtitleLabel.trailingAnchor constraintEqualToAnchor:self.titleLabel.trailingAnchor],
        [self.menuCard.topAnchor constraintEqualToAnchor:self.subtitleLabel.bottomAnchor constant:28],
        [self.menuCard.leadingAnchor constraintEqualToAnchor:self.view.leadingAnchor constant:20],
        [self.menuCard.trailingAnchor constraintEqualToAnchor:self.view.trailingAnchor constant:-20],
        [stack.topAnchor constraintEqualToAnchor:self.menuCard.topAnchor constant:8],
        [stack.leadingAnchor constraintEqualToAnchor:self.menuCard.leadingAnchor],
        [stack.trailingAnchor constraintEqualToAnchor:self.menuCard.trailingAnchor],
        [stack.bottomAnchor constraintEqualToAnchor:self.menuCard.bottomAnchor constant:-8],
        [self.exploitButton.topAnchor constraintEqualToAnchor:self.menuCard.bottomAnchor constant:28],
        [self.exploitButton.leadingAnchor constraintEqualToAnchor:self.view.leadingAnchor constant:40],
        [self.exploitButton.trailingAnchor constraintEqualToAnchor:self.view.trailingAnchor constant:-40],
        [self.exploitButton.heightAnchor constraintEqualToConstant:52],
        [self.statusLabel.topAnchor constraintEqualToAnchor:self.exploitButton.bottomAnchor constant:14],
        [self.statusLabel.leadingAnchor constraintEqualToAnchor:self.view.leadingAnchor constant:20],
        [self.statusLabel.trailingAnchor constraintEqualToAnchor:self.view.trailingAnchor constant:-20],
    ]];
}

- (void)buildOverlay {
    self.overlayDim = [[UIView alloc] initWithFrame:self.view.bounds];
    self.overlayDim.autoresizingMask = UIViewAutoresizingFlexibleWidth | UIViewAutoresizingFlexibleHeight;
    self.overlayDim.backgroundColor = [[UIColor blackColor] colorWithAlphaComponent:0.55];
    self.overlayDim.alpha = 0; self.overlayDim.hidden = YES;
    [self.view addSubview:self.overlayDim];

    self.logCard = [UIView new];
    self.logCard.backgroundColor = [UIColor colorWithRed:0.11 green:0.09 blue:0.08 alpha:0.95];
    self.logCard.layer.cornerRadius = 16;
    self.logCard.translatesAutoresizingMaskIntoConstraints = NO;
    [self.overlayDim addSubview:self.logCard];

    self.overlayTitle = [UILabel new];
    self.overlayTitle.text = @"Running chain...";
    self.overlayTitle.font = [UIFont systemFontOfSize:13 weight:UIFontWeightSemibold];
    self.overlayTitle.textColor = [UIColor colorWithWhite:0.75 alpha:1];
    self.overlayTitle.translatesAutoresizingMaskIntoConstraints = NO;
    [self.logCard addSubview:self.overlayTitle];

    self.stepsStack = [UIStackView new];
    self.stepsStack.axis = UILayoutConstraintAxisVertical;
    self.stepsStack.spacing = 8;
    self.stepsStack.translatesAutoresizingMaskIntoConstraints = NO;
    [self.logCard addSubview:self.stepsStack];
    for (NSString *title in [ExploitChain stepTitles]) {
        UILabel *row = [UILabel new];
        row.font = [UIFont monospacedSystemFontOfSize:13 weight:UIFontWeightMedium];
        row.textColor = [UIColor colorWithWhite:0.55 alpha:1];
        row.text = [NSString stringWithFormat:@"  %@", title];
        [self.stepsStack addArrangedSubview:row];
        [self.stepLabels addObject:row];
    }

    self.logView = [UITextView new];
    self.logView.editable = NO;
    self.logView.backgroundColor = [UIColor colorWithWhite:0 alpha:0.35];
    self.logView.layer.cornerRadius = 10;
    self.logView.textColor = [UIColor colorWithRed:1 green:0.75 blue:0.4 alpha:1];
    self.logView.font = [UIFont monospacedSystemFontOfSize:11 weight:UIFontWeightRegular];
    self.logView.translatesAutoresizingMaskIntoConstraints = NO;
    [self.logCard addSubview:self.logView];

    [NSLayoutConstraint activateConstraints:@[
        [self.logCard.centerYAnchor constraintEqualToAnchor:self.overlayDim.centerYAnchor],
        [self.logCard.leadingAnchor constraintEqualToAnchor:self.overlayDim.leadingAnchor constant:22],
        [self.logCard.trailingAnchor constraintEqualToAnchor:self.overlayDim.trailingAnchor constant:-22],
        [self.overlayTitle.topAnchor constraintEqualToAnchor:self.logCard.topAnchor constant:14],
        [self.overlayTitle.trailingAnchor constraintEqualToAnchor:self.logCard.trailingAnchor constant:-16],
        [self.stepsStack.topAnchor constraintEqualToAnchor:self.overlayTitle.bottomAnchor constant:16],
        [self.stepsStack.leadingAnchor constraintEqualToAnchor:self.logCard.leadingAnchor constant:16],
        [self.stepsStack.trailingAnchor constraintEqualToAnchor:self.logCard.trailingAnchor constant:-16],
        [self.logView.topAnchor constraintEqualToAnchor:self.stepsStack.bottomAnchor constant:14],
        [self.logView.leadingAnchor constraintEqualToAnchor:self.logCard.leadingAnchor constant:12],
        [self.logView.trailingAnchor constraintEqualToAnchor:self.logCard.trailingAnchor constant:-12],
        [self.logView.heightAnchor constraintEqualToConstant:140],
        [self.logView.bottomAnchor constraintEqualToAnchor:self.logCard.bottomAnchor constant:-14],
    ]];
}

- (void)runExploit {
    if (self.running) return;
    self.running = YES;
    NSArray *titles = [ExploitChain stepTitles];
    for (NSInteger i = 0; i < (NSInteger)self.stepLabels.count; i++) {
        self.stepLabels[i].textColor = [UIColor colorWithWhite:0.55 alpha:1];
        self.stepLabels[i].text = [NSString stringWithFormat:@"  %@", titles[i]];
    }
    self.logView.text = @"";
    self.overlayTitle.text = @"Running chain...";
    self.overlayDim.hidden = NO;
    self.menuCard.alpha = 0.25;
    self.exploitButton.enabled = NO;
    [self.exploitButton setTitle:@"Exploiting..." forState:UIControlStateNormal];
    self.statusLabel.text = @"Chain running...";
    [UIView animateWithDuration:0.25 animations:^{ self.overlayDim.alpha = 1; }];

    __weak typeof(self) weakSelf = self;
    [ExploitChain runWithStep:^(NSString *title, BOOL done, BOOL failed) {
        __strong typeof(weakSelf) self = weakSelf; if (!self) return;
        NSInteger idx = [[ExploitChain stepTitles] indexOfObject:title];
        if (idx == NSNotFound || idx >= (NSInteger)self.stepLabels.count) return;
        UILabel *row = self.stepLabels[idx];
        if (done && !failed) { row.textColor = [UIColor colorWithRed:0.35 green:0.9 blue:0.45 alpha:1]; row.text = [NSString stringWithFormat:@"OK %@", title]; }
        else if (done && failed) { row.textColor = [UIColor colorWithRed:1 green:0.4 blue:0.35 alpha:1]; row.text = [NSString stringWithFormat:@"FAIL %@", title]; }
        else { row.textColor = [UIColor colorWithRed:1 green:0.75 blue:0.35 alpha:1]; row.text = [NSString stringWithFormat:@"> %@", title]; }
    } log:^(NSString *line) {
        __strong typeof(weakSelf) self = weakSelf; if (!self) return;
        NSString *prev = self.logView.text ?: @"";
        self.logView.text = prev.length ? [prev stringByAppendingFormat:@"\n%@", line] : line;
        [self.logView scrollRangeToVisible:NSMakeRange(self.logView.text.length, 0)];
    } done:^(BOOL success, NSString *summary) {
        __strong typeof(weakSelf) self = weakSelf; if (!self) return;
        self.running = NO;
        self.exploitButton.enabled = YES;
        self.overlayTitle.text = success ? @"Chain finished" : @"Chain finished (partial)";
        [self.exploitButton setTitle:success ? @"Exploited" : @"Exploit" forState:UIControlStateNormal];
        self.statusLabel.text = [NSString stringWithFormat:@"%@ - %@", success ? @"Environment active" : @"Partial", summary];
        self.statusLabel.textColor = success ? [UIColor colorWithRed:0.3 green:0.9 blue:0.4 alpha:1] : [UIColor colorWithRed:1 green:0.55 blue:0.3 alpha:1];
        dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(2.2 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
            [UIView animateWithDuration:0.3 animations:^{ self.overlayDim.alpha = 0; self.menuCard.alpha = 1; } completion:^(BOOL f){ self.overlayDim.hidden = YES; }];
        });
    }];
}

- (void)openSettings { [self.navigationController pushViewController:[SettingsVC new] animated:YES]; }
- (void)openGestalt { [self.navigationController pushViewController:[GestaltVC new] animated:YES]; }
- (void)openCredits {
    if (NSClassFromString(@"CreditsVC"))
        [self.navigationController pushViewController:[NSClassFromString(@"CreditsVC") new] animated:YES];
    else
        BQAlert(self, @"Credits", @"Murk / merybist / mak5er / reeyanu");
}

@end
