Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798048351;
	b=Gx/LxqSaY+uXIgYmc52aBXX3O11i1+HmBPEPfj/YNRPAUm9Nl1edWE5FGUExEyzZLPS3
	 ZIRBkP4oRpIePTqpVUQ/AhqaFn6xlet5z+URmztiA5sob3e7Lw83gSBSwyHvO/tSe+FDk
	 SiEwhJ9c7KWLZDNSiLelUNNpzd4o6/eW6nwNXvdYCj4aAwZUrSl+jLlPDHapZEKeQFVvP
	 h3bOz3SrcNizOyNZvIT63KUOWuchPqr18DkfuqlTwRuQKYEn7BlbIA0d68R0QIp5eir/k
	 XntlsHdGMWWPcVA0CrRiMsms6mmYI+wCfesTT03bYP1NxBpCua4p7GLrthmhp0wnzJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798048351;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=e49fu7t0ObDlO530Hxk6C7J6rtwuvU2/lbaHMpAw78U=;
	b=DDcgP8zxZ76GYsFmyXjZMMjWg+QpmKQOw0JYCPK54XL1j+3beyvLYvIzwAryJs7UsfFR
	 nbfbmov8InEKMC1XszTu12Aeqxxzo7Q8OyZYQtIXJv0Z5CGV2qC1MvHMwLspvzmA0lGLv
	 skzFYfZZMrQHJf/pvhyLG80CvuDB+yoXr0/kXQwQ0JQd6qvfaem45gCd4zu+jFVuyVixX
	 NwZZArt+jtW8CsnAG4sp3zG2fIckYgyNzIIcFwzOID6pEX1AqgG5KflvGuIGZKHYa4Cg8
	 HKN4/PV8u1KkTgZ+OHYi3Fusub0/XiPrd7NSd7bMok5OqOH2KqIPoA+wglbfPDxjnFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=b45EanYd;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 836E7606A31A
	for <printk@lists.linux.dev>; Wed, 23 Dec 2026 17:52:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 836E7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=b45EanYd
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bd97590eb2so16745645e9.2
        for <printk@lists.linux.dev>; Wed, 23 Dec 2026 09:52:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1798048350; x=1798653150; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=e49fu7t0ObDlO530Hxk6C7J6rtwuvU2/lbaHMpAw78U=;
        b=b45EanYdx0N31KHO0RR4n6SK7VExDPUhsQ/D77d7Vtt6ez1joeo4WgbCS9aIR7wKFW
         R4UUDID1IACKbh+s54WQ4JkQUjpK6tJzFT/woNDX9bnClU6Ez2Tva7kwkolE2h+3WHlg
         W+oQkfGZ1svj71EUQCBt/mrajbZ6Q9KAeF361kOLRJAxbxtvakRFyTEF8iSC+MfsBzNY
         ttqUwVeWVo0QnYqvXMCTs8yL5dZZOeCTdgE9LnlaUP6oEGp+4NCXb2iJelOsJg340o/K
         vXkZPVzHKykV0E4nPT1FZ3fZ4lo1YTCz+2foHGfPRl0kjEQvGOf9DurqgMA8CvJ0InHw
         42xw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798048350; x=1798653150;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=e49fu7t0ObDlO530Hxk6C7J6rtwuvU2/lbaHMpAw78U=;
        b=Ab6cTRvzHuicdVBmepMyR9qhk8GSi6HSrBl2IXhcrm+dIXoEytpJm8Uk1cqHIdckfG
         vYgWpEU80NgQ/nGyjnrMSGhO+n7GQ4Q2pnJe6+rHnuE0sAVK4krCPsEhFL6bgRbWkT6K
         7ETi0cGBMg4rtPduo1v8u2JwM+SZAk/labu7OFsmJTJe6kNUn5r0317Ua+VbL68QAw4r
         db7iQwUtvzOSsBOm0Mt+9MOl07hqTBgpZBORkOb+PezbfMKJyv2TMtQ87GQVdVKlfvys
         yZemX0AvEi03wtFss7wHhExhPSHPKoYk/Yv7AcuHexj61xPhCAX4RrSr/mSvf8vTaAgw
         GV5Q==
X-Forwarded-Encrypted: i=1; AL+hErGSBzo45/7/RoKfxAb1ysk5wS0l0vreZRikEaosZ7kMuwUiiBNuHeBBS7fx24bFWkAvwjHNqYw=@lists.linux.dev
X-Gm-Message-State: AB4q+uHDxqimarShwaaxziXIvKAMZo5RMG+6u045BamnrkihsV/QYuZO
	7Spnm/7bmBOzVAokKhq+Pgn4xvXgOfpnH+jCREX4g1YFCrLGGb/HjKKhuvZDriduWME=
X-Gm-Gg: AZFdTZf8vEAIk2jqnivZVoGifpTnn7cTmPbsXVe5mYGG67ma3zl0Fpwt/UHP/X+FCea
	yE+vp3Z3MPdIlIif8+j7QnOEDFO3PvuRh6FeXckyDlJa8+0Aqsr8lZW96QzhrbQ5HAgLyCAIkv4
	W9mdD71lVKK4UvqWfyx0AjC03Sce4R9EBE+w04HjxTcn1uLdgAWHzE6jiL+TAC/s/w7yrnUIDUn
	l2HOPgFAjSFVpapiVdGsRZqYkpHtsSJM6mruoiK9VGtofR298rPRAasNbKTabvi9LArbOZ1+ERb
	zwuYh+72347DpFRp1p3T8GVEdk5a+C+NspWhpVhwbEdiqbads2O7UnQDm54iglIohliYIM6p1Pt
	IhDssW9KM51/0oRWBH+rt5XXM/ZyWtguOJx4iXHkTdKnjBfA+DK8rjl05gC33wDMgOynXoC2uMA
	whKWs21I4tBcJSPwzabbs5j3VsqsfSUBNfBiB/dZBlkQxod2PklSeqbLeFw6p8HDohRvJ1VoDGc
	p5G5G3TnDoI7I6v4vskfatuNiuOHm91a3o+bUaBH+DMGOC5e7p14B74Y2Y+OqAqmlBZKAnDOtRX
	1CfozzznqpVWelOXyDB6ALPGGASaqISY1GGukR7FDFdBYIISL7/XiNAG6Q5vLdaR6VRZULyxCw=
	=
X-Received: by 2002:a05:600c:5246:b0:4bd:c0ee:2050 with SMTP id 5b1f17b1804b1-4bdcf8e35ffmr111010495e9.28.1798048349946;
        Wed, 23 Dec 2026 09:52:29 -0800 (PST)
Received: from pathway.suse.cz ([176.114.240.130])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2f95dcsm391245755e9.7.2026.12.23.09.52.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 09:52:29 -0800 (PST)
Date: Wed, 23 Dec 2026 18:52:27 +0100
From: Petr Mladek <pmladek@suse.com>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	John Ogness <john.ogness@linutronix.de>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Rasmus Villemoes <linux@rasmusvillemoes.dk>,
	Peter Zijlstra <peterz@infradead.org>, printk@lists.linux.dev,
	linux-kernel@vger.kernel.org, Kees Cook <kees@kernel.org>
Subject: [GIT PULL] printk for 7.5 without the controversial changes
Message-ID: <aywKW2RlP7DJ-Sdu@pathway.suse.cz>
References: <ayqzfj2Z0jcme4Y4@pathway.suse.cz>
 <CAHk-=wgOs=mO_zSA3PH9sgFwh1jmw=Xn=wkjOpd=R3o0=d6jtA@mail.gmail.com>
 <ayvkYvMHUaXayMX8@pathway.suse.cz>
 <CAHk-=wji=o8Sbx+JgFa+yjBAT+9uPttJFYE3OE9zvUW7hzrmnw@mail.gmail.com>
 <aywHlyeD69f-XJBt@pathway.suse.cz>
X-Mailing-List: printk@lists.linux.dev
List-Id: <printk.lists.linux.dev>
List-Post: <mailto:printk@lists.linux.dev>
List-Help: <mailto:printk+help@lists.linux.dev>
List-Subscribe: <mailto:printk+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:printk+unsubscribe@lists.linux.dev>
List-Owner: <mailto:printk+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <aywHlyeD69f-XJBt@pathway.suse.cz>

Hi Linus,

please pull the latest printk changes, without the controversial
vsprintf-kallsyms topic branch, from

  git://git.kernel.org/pub/scm/linux/kernel/git/printk/linux.git tags/printk-for-7.5-without-vsprintf-kallsyms

================================================================

- Preserve the sign of seconds in %ptSp

- Prevent infinite spinning for nbcon context under port lock

- Print irqtrace events in emergency section only from lockdep

- Do not skip entries on page border in printk index

- Code and documentation cleanup

----------------------------------------------------------------
Avi Weiss (1):
      printk: Fix skipped entries after index iterator restart

Breno Leitao (1):
      lockdep: Move the emergency section out of print_irqtrace_events()

Chris Down (2):
      docs: filesystems: proc: Document the nbcon flag in /proc/consoles
      docs: filesystems: proc: Clarify the p flag in /proc/consoles

Eliav Farber (1):
      serial: core: Don't spin for nbcon ownership with the port lock held

Hungyu Lin (1):
      lib/vsprintf: Preserve the sign of seconds in %ptSp

Nguyen Ngoc Thang (1):
      printk: annotate the intentional data race on the data block id

Petr Mladek (1):
      Merge branch 'for-7.5-uart-lock-fix' into for-linus

Safocl Stollmannovic (1):
      printk: fix duplicate extern declarations

Zhu Jun (1):
      printk: ringbuffer: Annotate speculative record reads

 Documentation/filesystems/proc.rst |  7 ++++---
 include/linux/printk.h             |  6 +++---
 include/linux/serial_core.h        | 38 ++++++++++++++++++++++++--------------
 kernel/locking/lockdep.c           |  9 ++++-----
 kernel/printk/index.c              |  2 +-
 kernel/printk/printk_ringbuffer.c  | 28 ++++++++++++++++++----------
 lib/tests/printf_kunit.c           | 15 +++++++++++++++
 lib/vsprintf.c                     |  9 ++++++++-
 8 files changed, 77 insertions(+), 37 deletions(-)
