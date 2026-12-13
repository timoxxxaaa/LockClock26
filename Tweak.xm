#import <UIKit/UIKit.h>

@interface SBFLockScreenDateView : UIView
- (void)_updateLabels;
@end

%hook SBFLockScreenDateView

- (void)_updateLabels {
    %orig;
    
    UILabel *timeLabel = MSHookIvar<UILabel *>(self, "_timeLabel");
    UILabel *dateLabel = MSHookIvar<UILabel *>(self, "_dateLabel");
    NSDate *now = [NSDate date];
    
    if (timeLabel) {
        static NSDateFormatter *timeFormatter = nil;
        if (!timeFormatter) {
            timeFormatter = [[NSDateFormatter alloc] init];
            timeFormatter.locale = [NSLocale localeWithLocaleIdentifier:@"ru_RU"];
            timeFormatter.dateFormat = @"HH:mm";
        }
        timeLabel.text = [timeFormatter stringFromDate:now];
    }
    
    if (dateLabel) {
        static NSDateFormatter *dateFormatter = nil;
        if (!dateFormatter) {
            dateFormatter = [[NSDateFormatter alloc] init];
            dateFormatter.locale = [NSLocale localeWithLocaleIdentifier:@"ru_RU"];
            dateFormatter.dateFormat = @"EEEE, d MMMM";
        }
        NSString *rawDate = [dateFormatter stringFromDate:now];
        if (rawDate.length > 0) {
            NSString *firstChar = [[rawDate substringToIndex:1] uppercaseString];
            dateLabel.text = [firstChar stringByAppendingString:[rawDate substringFromIndex:1]];
        }
    }
}

- (void)layoutSubviews {
    %orig;
    
    UILabel *timeLabel = MSHookIvar<UILabel *>(self, "_timeLabel");
    UILabel *dateLabel = MSHookIvar<UILabel *>(self, "_dateLabel");
    
    if (timeLabel) {
        timeLabel.font = [UIFont systemFontOfSize:96.0 weight:UIFontWeightHeavy];
        timeLabel.transform = CGAffineTransformMakeScale(0.88, 1.32);
        timeLabel.textColor = [UIColor colorWithWhite:1.0 alpha:0.78];
        
        timeLabel.layer.shadowColor = [UIColor blackColor].CGColor;
        timeLabel.layer.shadowOffset = CGSizeMake(0, 2);
        timeLabel.layer.shadowRadius = 6.0;
        timeLabel.layer.shadowOpacity = 0.25;
        
        CGPoint timeCenter = timeLabel.center;
        timeCenter.y += 14.0;
        timeLabel.center = timeCenter;
    }
    
    if (dateLabel) {
        dateLabel.font = [UIFont systemFontOfSize:17.0 weight:UIFontWeightSemibold];
        dateLabel.textColor = [UIColor colorWithWhite:1.0 alpha:0.85];
        
        CGPoint dateCenter = dateLabel.center;
        dateCenter.y += 28.0;
        dateLabel.center = dateCenter;
    }
}

%end
