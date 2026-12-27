package com.sonymobile.album.cinema.util;

import android.R;
import android.animation.Animator;
import android.animation.AnimatorListenerAdapter;
import android.view.View;
import android.view.ViewPropertyAnimator;
import androidx.interpolator.view.animation.FastOutSlowInInterpolator;

/* JADX INFO: loaded from: classes.dex */
public class ViewAnimatorUtils {
    public static ViewPropertyAnimator createFadeOutAnimator(View view, int i) {
        ViewPropertyAnimator viewPropertyAnimatorAnimate = view.animate();
        injectBaseAnimationProps(viewPropertyAnimatorAnimate, view, i);
        viewPropertyAnimatorAnimate.alpha(0.0f);
        return viewPropertyAnimatorAnimate;
    }

    public static ViewPropertyAnimator createFadeInAnimator(View view) {
        ViewPropertyAnimator viewPropertyAnimatorAnimate = view.animate();
        injectBaseAnimationProps(viewPropertyAnimatorAnimate, view, 0);
        viewPropertyAnimatorAnimate.alpha(1.0f);
        return viewPropertyAnimatorAnimate;
    }

    private static void injectBaseAnimationProps(ViewPropertyAnimator viewPropertyAnimator, final View view, final int i) {
        view.setVisibility(0);
        viewPropertyAnimator.setDuration(view.getContext().getResources().getInteger(R.integer.config_shortAnimTime));
        viewPropertyAnimator.setInterpolator(new FastOutSlowInInterpolator());
        viewPropertyAnimator.setListener(new AnimatorListenerAdapter() { // from class: com.sonymobile.album.cinema.util.ViewAnimatorUtils.1
            @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
            public void onAnimationEnd(Animator animator) {
                if (view.getVisibility() != 8) {
                    view.setVisibility(i);
                }
            }
        });
    }
}
