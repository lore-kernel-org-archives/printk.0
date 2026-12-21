Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797866190;
	b=E1v4fHtPWP3JUNC7BGdovyo1KVC7aC3k1w5vP2VDPAQXjFUY3yMxmUIr73xiZHNQPXnM
	 9kMGNpWap0+eN59qlPfOw+b5ZaCc9gKJLYTqvqo8L4H0BOW/2P4r+GzWI2L3Qv3Pr2GEp
	 FaFA7PWyaHn7YYi5X4EhGW/lvT4nNHQGihtK+sNEtwgYaBaHGilMSNzYEDsh+rHzeZiI4
	 N2qP+3+XQc0yqCzfrL2dnkm2cR7ctc22m3LSfBtle8igC6ei31HuQzwvmGKikIF5Q98rC
	 Y8xQYmfIG6LSTkeV6bE/8tlqTjeI0jAcAgbDQeQ/3tk6QmNSbDw68mteAjaWNyHpfKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797866190;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=3hb/3vYylFn0sZEepVpEz+5/l7NBD7YJIj/Zp46h/5A=;
	b=at5xp+m2kQOy9kdMOFoPc59gUouTJeBrN1+x0JZ3+HdDESm1cFZGygT6Ec7j+P2fFVqy
	 mLh8kKwcvI/hV9HJrdHf2GbBiTUXC3Jczg+QLu2WJxE4GA5TDh4ZqJrgi0ZBwnGuyEiV7
	 W87GoUizgIw0ZEazYNPehtR6UzH5rUhmi6+UVhJ4BQjkzuqN/r/uEH68yVdaCj/yebYce
	 xXJx84RcJegfvd471J0Ik9gbrzlNPb86+inqQo3vbusImZNny3pcW69pukByiMKsbDl5f
	 0ckFUP6iH+HIzKHTxN4DskB+u7yFKymqb4hkvYNVqhojOFRIBv5TR3bo+H5fO1QyDWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=YLO5l9VY;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1264E606A31A
	for <printk@lists.linux.dev>; Mon, 21 Dec 2026 15:16:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1264E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=YLO5l9VY
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4ebf0a48c3aso2597191f8f.0
        for <printk@lists.linux.dev>; Mon, 21 Dec 2026 07:16:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797866188; x=1798470988; darn=lists.linux.dev;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=3hb/3vYylFn0sZEepVpEz+5/l7NBD7YJIj/Zp46h/5A=;
        b=YLO5l9VY5IPVREsgun3DXH+xT4DaFCKaAIKBxeN+dyjvtFffDXClPmQduC0ox8maJu
         yH3H2vTAr8iY0+2Ci1mh6H7Y/HZ1hCtlxMXXoFy/HMd7Ze6e3lQIc6XsHvRs6n9SSLAJ
         o+899t03im7WARjHg+v4hnQu0/cAjxWe0e36g=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797866188; x=1798470988;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3hb/3vYylFn0sZEepVpEz+5/l7NBD7YJIj/Zp46h/5A=;
        b=G+HnkHUbR3Qm5YVfpu/bpNgrTM63Js+rg+Dm83Y28BGB/9/6RYcQPcRqa2LMkwKSlz
         iVIzci4QkCu2zDo2ULWtZqD/NRvaCPc6mXVfIRHJHb5xOarK7/xMktCFV+DJmvBMwO+i
         B79T7fHQzoM/wK/UnR47T+qAlyiHoqmPT8Vy2a2dE8RW2ihjVSdttA6oKo/lflcOMwid
         q9zq0RtczQDP8N+rkZKt1NmiIujPetKcNsjm4MM0QCiYU2MMJanRF2HhoQggTsHuYjLT
         /iUIzBimz/xQTQnIJetUEdOwR336HVPhUMOYg9UIGPmrTiuURZbeNGZREHEo0hz+jy0E
         umtQ==
X-Forwarded-Encrypted: i=1; AL+hErH9alev+s6ROnm9yoi7zyg8NfNI0gjBTm7DTW7P4dlDOOkme+b72qO+ovUTDxF1ymFtHdrSnh4=@lists.linux.dev
X-Gm-Message-State: AB4q+uFLA2w9dQEV5WWUUxx2ysTTgjKQK/OCEZwIVecaV9u+gYj016k0
	iTYd71kn7bSwKfIIfway9d5JPLGP8DBwtTavIaL74clJuoQBDUkbh0owgQCTnhDrvHM=
X-Gm-Gg: AZFdTZfXtVCLwCYAhPNg+71xW78q9mYwItFQwttqCpWYGLfn6DIKrgy2s41uY5bkomN
	KHNtrzOxiZDc1P+5eTfqmQri3oGEuqxr8fRvV1pK56nSA5oXf4DA2pX2g6SgZQ1PufsOri6sLBD
	U9Ec1gPapmc0IKTPe9a4GXJjpd8ap/vIg+GTmAuOrIMf5ks5bO73Af5D40nagTZ71a9ZQmasYpj
	WR+yeTcb5qmaI/3cN9yH9WVnhgukhMbl1LhLauW7g0yF5mYUk0f3GxS514MXbrYFn2tqQNqvt/S
	BOhn7gy+URwKxC3y3r+aeAMzl9QmeBPSZeHfGuCK6766XA0GDHXKmV3WsBB62wyQ/HYYzjmytWJ
	euYX80wBZNRpWoK3AMEJ1Jag6rkAG7CO5XuD1ABcsY6+LpskhF1ZcyBtpmzKf9+l6yRCDa6h4AH
	7kJ5cryBLJNxXd1akkOWFsPgOkbVdv3i6KsK9QnPdO2nZ4w3TtbZTIg6vROk1nAt4fe+ARl6vQ5
	GCTwSfrpLxwdxkPrBj/vZdFS7Hz8eON0k7aajp5G+OikXHitZy5WwvPGitcZ2ypEB6S1tbZF9XC
	CkF3JaOUyTFNyuE28ZIJv5v7/57/khSa6agqA4eI0hQcmghoeW7TyS+O/mLQ/fPYksl11UtuxnB
	RxHBy0OOjCoHEGq7mb8AqWFvt+YAxBsW9NqeFbc1B7UndRiuf1rFBEg+GYhMgDfwSv65mILjNoV
	lEPsAZ9IMrS552X3aISfcYhvn535EKatAYaoLjrvLX1fHMvk7JqF+w/0JK+7ytKMXywA6wHw0LU
	g/6yG7esMdnG3k9h8fwV7dp7F7w+Ck=
X-Received: by 2002:a05:6000:310d:b0:4ed:6fa7:9d67 with SMTP id ffacd0b85a97d-4eef68e8b6dmr10692634f8f.15.1797866188521;
        Mon, 21 Dec 2026 07:16:28 -0800 (PST)
Received: from chrisdown.name ([2600:1900:0:4a05::1])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef09175d53sm18797025f8f.56.2026.12.21.07.16.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 07:16:27 -0800 (PST)
Date: Mon, 21 Dec 2026 15:16:25 +0000
From: Chris Down <chris@chrisdown.name>
To: Petr Mladek <pmladek@suse.com>
Cc: sashiko-reviews@lists.linux.dev,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	John Ogness <john.ogness@linutronix.de>,
	Geert Uytterhoeven <geert@linux-m68k.org>,
	Tony Lindgren <tony.lindgren@linux.intel.com>, kernel-team@fb.com,
	Joel Granados <joel.granados@kernel.org>, printk@lists.linux.dev,
	Breno Leitao <leitao@debian.org>,
	Xuanqiang Luo <xuanqiang.luo@linux.dev>, kernel-team@meta.com
Subject: Re: [PATCH v9 11/18] printk: Toggle ignore_per_console_loglevel via
 syslog
Message-ID: <aylCyfD39I62IK-J@chrisdown.name>
References: <cover.1796617059.git.chris@chrisdown.name>
 <5e68fdd58a841dea5cff7faa05b052d95dd532cd.1796617059.git.chris@chrisdown.name>
 <sashiko-outbox-253279@kernel.org>
 <axtvtjQxUHF5bwpK@chrisdown.name>
 <ayFoZJioar4n1xwr@pathway.suse.cz>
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
In-Reply-To: <ayFoZJioar4n1xwr@pathway.suse.cz>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

Hi Petr,

Petr Mladek writes:
>It should remove the need of adding saved_ignore_per_console_loglevel_forced.
>
>So, it should simplify the entire logic here and hopefully remove
>most or even all the above mentioned problems.

Oh that's a good idea, I'll do that in v10 instead of keeping the saved
state.

One thing I ran into in testing too is that systemd-shutdown reads the
first field of kernel.printk, and writes a higher loglevel to it when
that's too low for its own messages. So that probably needs some
consideration.

Thanks!

Chris
