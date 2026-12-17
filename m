Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797546734;
	b=MSbcfgv78L+L1Q3/TUUqsmoRjxsWCKvjXSwwCvhg/C2CuhhpMWNXSmuUWZh2FR8m+V94
	 H8xBikJaZz57ARlE+w5BmOqWZQPQUzj/CvxLLvfuvkFUR3AqVXWWpJEsSOuSrN7Nc+jKV
	 TGDqlLPZ42tPRBNo3AKgxMeJQ5NlS/so6/EGiNdnd3DffEUR/mITLvRslbzpfcP8wd6Vl
	 o/3RkZa75USUzz35zbHoloAt+77uLwXtIJAhoH7SxbcvvP2JBpDWn6Jx8qMcIYFVbTa57
	 4IUruNkl/AIKDHkF5yFrI9QVHCuv0GN5QE7dTOyC9jLz8eqfhLizrbyCBOxV3bnfOfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797546734;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=8zMDjem6/hytRYEzTMuCkGL9/U1poKHZr1ByQWLPMFQ=;
	b=aAgGTcCURZjQZozSbmhjJmhbQD33PAipQLPVba+b0wvk4NxEDzs1D8X+aJobDMi9dFGF
	 bwdflwV7CJ8nnJW7Zrdb0q2hT6XsO4QNyiNEv5Mdl/uoPBoRaj80wgBjeSjw7GM5Crsoh
	 F/YOVU7iRNSkb9ktO6vY1ia7ow6xoxDVeoqH7BVYS+m2pCNDQSF5p0wl4Obh+aCV2pMlA
	 V5/atq1UKosE593fBKKjcoTHYxsGT5aIv1i6RRQS0zZOYkLDaTb4zCP0lKGSUCyNeBuU+
	 6/wQnsQv//Y1rNnX/jSJbI7WmZpIQLx+SQDUTXqI+PL+fEWfTGxL9LMCsRxQ41vKXgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RvcTPifF;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6897606A329
	for <printk@lists.linux.dev>; Thu, 17 Dec 2026 22:32:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6897606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RvcTPifF
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-498f5fa5103so730311f8f.2
        for <printk@lists.linux.dev>; Thu, 17 Dec 2026 14:32:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797546732; x=1798151532; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8zMDjem6/hytRYEzTMuCkGL9/U1poKHZr1ByQWLPMFQ=;
        b=RvcTPifFKzwa7Q5x1ixiT3hyFYZ5AKi7KabUIk5CkVP6akxfzLCuqW59jJcEq+0PY6
         /r1iUIQLrypN0Rq6VnE7yHspbe4nv1Z6sEqSpq8pXUiD2ZfBkW/0iXctwhsBwlaGZlEg
         vI4cGhqdflXQ7rX++CBTgvfbSZwfLeflNumSx3ilytX5xRTxMjdFrZXIXWmIZsyBPs48
         FQBINvqAv+ybcIxuFSxuV2cK80SnPA1+PL+g+DKYgPO4r1HvEC0ntB+rzwlwa/b2Kcvz
         6rj3raCdz9pRxaoMRxSKVFNVxdfnBeI/fAggQ62onitaYX2k1w7eYPxDYKyLT3oAN/OF
         MAsg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797546732; x=1798151532;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8zMDjem6/hytRYEzTMuCkGL9/U1poKHZr1ByQWLPMFQ=;
        b=MkkfTPZS+R7rBxCZfRDyqFr1z50H/zuSUUqpNgZ5u/UMvLJSRa8PuQGPe7eBwfw481
         MeVMoGY2iOmlLMhz+r76POSFazpjigyOpAyMUBhZwKutWbLoDBYZGecHQGwCtiyn2TNM
         IvCJzO4hoekT5ZwYYAfTkF5bcNqhVK08EYCoQg3Cu3q7HENdO8hPhCcSgPOE8XY1+Pkr
         J3F/2ssN2kF8msG95yW32VKamBJShso3rchaC+YzN69nF5zgFfNhX5yxVns7hFayua3X
         lST4L0VSYBtHbdRTAuYFpgwP7bz6dQExIXywJE/1Uy7DrjCL/mKwIZ1qNVumvXi5iGoX
         UKQA==
X-Forwarded-Encrypted: i=1; AL+hErE8kQE5aNJHpMpaFNMfLnVhbmAWhSAW9e9kjR+VbulzCvTD7OwZoJ762CCiwg90aOGQpcq7Pm4=@lists.linux.dev
X-Gm-Message-State: AB4q+uEUaReYog7XtQwhZzmL/NYtRX7/5nmg7/5veXPb8U3CsD7V5XjP
	JuVwtm+tUXy6gneDBKkxbNhFueMdsoR/nWLjBfmCIcM56SFcXAfjoIJE
X-Gm-Gg: AZFdTZfM/doHqmtbd1tvEB26LRU9FL+tEmCEQRdsNJkMQkaHRajgiIMw6O+j4j4PEFm
	u1g2Z+aIMaalidOzvfKgoKtD2XqC6J9NjOo3qT17lrs0rdagdYE3Uc7OWgSd/YxfKsLZLrGEXZb
	X66bKx6dkYSNJxM5xATtIAOfTd0X166nbs0vbiHsdCouuK/MtFZjlqlsPilaRnvQdrOk5ocUWzQ
	Jgrbd/VAqMXZEimkpkiveFXXoUen6tsm7Vjwu2ywgsbINCDAx9iYNaKQ2FwfxjY438LAaw6ClMW
	ZZAIhcpYEkN7pZQgjJI6T2Gt1DM8whbILPZqgVBIoRjYdk2Gel4tcOEEn9LTqEXsV1ibLWyTEMo
	N8hgFEP8D0qPWgM0LDolGhqpmhx0cCqZyrur6xqzYA1e8MnQ8GL/2SS1+WY020Zdp09A2iiDoRZ
	xcr8rzfHyxbCNTqAIYvDhL6vIspKPbYRVumcw2DklY/oCzm7IUH2tWVyfpf4VB2tEM5yGHF2AzJ
	gSHsOBu7jpXIWZ5qifD/iSo+4Cb4OQbjjnTL3mgJRW/19Nqvud1boDDoFPw0APWHTIxFAuSX3ov
	HUQuTCRhQk3nK/M1L8PddH+S3c7p76r+LlGZsnDD7NIiWdYOt5EVDNkRkvqRYS4mv7YTuGGP4Pb
	Y+ZEnyNATP4EYGQA+DMtfKH05w4rmhsmF
X-Received: by 2002:a05:600c:8b74:b0:4bc:366c:3a34 with SMTP id 5b1f17b1804b1-4bd9e0be438mr54974945e9.14.1797546732104;
        Thu, 17 Dec 2026 14:32:12 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ed325d63a4sm1247670f8f.29.2026.12.17.14.32.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 14:32:11 -0800 (PST)
Date: Thu, 17 Dec 2026 22:32:10 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Petr Mladek <pmladek@suse.com>
Cc: Chris Down <chris@chrisdown.name>, sashiko-reviews@lists.linux.dev, Greg
 Kroah-Hartman <gregkh@linuxfoundation.org>, Sergey Senozhatsky
 <senozhatsky@chromium.org>, Steven Rostedt <rostedt@goodmis.org>, John
 Ogness <john.ogness@linutronix.de>, Geert Uytterhoeven
 <geert@linux-m68k.org>, Tony Lindgren <tony.lindgren@linux.intel.com>,
 kernel-team@fb.com, Joel Granados <joel.granados@kernel.org>,
 printk@lists.linux.dev, Breno Leitao <leitao@debian.org>, Xuanqiang Luo
 <xuanqiang.luo@linux.dev>, kernel-team@meta.com
Subject: Re: [PATCH v9 17/18] printk: Deprecate the kernel.printk sysctl
 interface
Message-ID: <20261217223210.35aeaa5e@pumpkin>
In-Reply-To: <ayP0iyF0WFnGkmYj@pathway.suse.cz>
References: <cover.1796617059.git.chris@chrisdown.name>
	<7ab03b2dd9ea37d81c47502b64bbd59c4b6a9eba.1796617059.git.chris@chrisdown.name>
	<sashiko-outbox-253307@kernel.org>
	<axtvvtUrDj1iA3eX@chrisdown.name>
	<ayKNH7ysjjCKWmzb@pathway.suse.cz>
	<20261216163448.523dacd7@pumpkin>
	<ayP0iyF0WFnGkmYj@pathway.suse.cz>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Mailing-List: printk@lists.linux.dev
List-Id: <printk.lists.linux.dev>
List-Post: <mailto:printk@lists.linux.dev>
List-Help: <mailto:printk+help@lists.linux.dev>
List-Subscribe: <mailto:printk+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:printk+unsubscribe@lists.linux.dev>
List-Owner: <mailto:printk+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Thu, 17 Dec 2026 15:41:15 +0100
Petr Mladek <pmladek@suse.com> wrote:

> On Wed 2026-12-16 16:34:48, David Laight wrote:
> > On Wed, 16 Dec 2026 14:07:43 +0100
> > Petr Mladek <pmladek@suse.com> wrote:
> >   
> > > On Thu 2026-12-10 22:36:30, Chris Down wrote:  
> > > > sashiko-bot@kernel.org writes:    
> > > > >Should this warning be guarded with SYSCTL_USER_TO_KERN(dir) so it only
> > > > >fires on writes?    
> > > > 
> > > > v8 only warned on writes. v9 warns on reads as well because Joel asked for
> > > > that [0] given that the sysctl is meant to go away entirely. It does mean
> > > > that the first sysctl -a after boot prints the warning, though, and
> > > > 90f3c123247e ("panic: only warn about deprecated panic_print on write
> > > > access") went the other way for panic_print a few weeks after that
> > > > discussion, for the reason given in the report.
> > > > 
> > > > Joel, Petr, would you rather keep the warning on reads, or do the same as
> > > > panic_print? I think following panic_print is the safer choice, but it was
> > > > your request, so I'd like to hear what you think first.    
> > > 
> > > I prefer to keep it even for reads. It will help people to learn about
> > > the new interface.
> > > 
> > > We could always change it later when people complains.  
> > 
> > You need to give people a chance to update any startup scripts.
> > Especially if they need to be able to run old and new kernels
> > with the same userspace.
> > 
> > Even a message might be a problem since the level might be being set
> > very low very early in order to avoid too much data being sent to a
> > serial console.
> > 
> > From a point of 'not breaking userspace' can you even remove it?  
> 
> Honestly, I am not sure. But the /etc/sys/kernel/printk interface
> is really horrible. I believe that only few people know what the 4
> numbers mean and how to set them.

I found a sysctl.conf that I think I wrote that changes the first
value to suppress INFO messages.
(They were taking too long on a serial console.)
But I might have looked at the kernel sources...
OTOH that is an embedded kernel that will probably never get updated.

Is that one of the few places that passes a 'vec' to dointvec?
Having a wrapper function that actually validates the numbers and,
at least initially, only generates a messages if anything other than
the first value is changed might be more sensible.

You definitely don't want sysctl -a to log anything.

David
 
> 
> Also it won't be sufficient when people start using per-console
> loglevel, ...
> 
> Best Regards,
> Petr

