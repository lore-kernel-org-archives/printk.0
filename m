Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918509;
	b=hW6XgV831WPN8ymE8kfrgTaEqHIocM0wXwtlGAMib6CgEI+k62i/glPeSvGqon4hzs2T
	 VGWMy5ravMQDG/0LYT18Z/bH0GkF270KZOM34sR2Tdr+1xpyK9Jor31lHIENQCrpszIAc
	 qqZAqAUjTdi4kooeTAhRJcIXh/8UPQ66Lu65JkXu3+EpdFDTYJZhnEkFw/YJZsZQa0TsG
	 PodwQXdvzgWsGbGaayzhmaI1dWxtBEi99dyFEpRYcK0UEkEVPTB6YvpHbAnXI7Gw0BVJY
	 QgQax/xbkFp/37ts7cIfnrRWYJj7vwl280vZjv+T6euwk0QBc442axqlQsywX7LGcwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918509;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=xsyL1Es411xQBtWrzALaGJ6USL6Kr6aPHZ+rzXxBi5c=;
	b=xrPrVn4PRZWJR4g7BHCikQMuCIFM04QZXqiz9TLAWtORwdIw/3IajYPkMxdkEoihKKkx
	 WX/cvbyGWl37xzuiyynuIOcSZMmB/41KlWnOczOwpFsul3ARqk/To49VKFQ3dz7gfRSOR
	 V8ekPyW27ZSxG/aisjNlik9VI6lkhf+C8DEeSyqbsohPqz08uwnvblvgYlCd2AGOz7vAm
	 4I980dLmwOuwP0MuW4M9UALdRzb9TyxtH1zRrVCCOmtcNFV/Nzj71XDHJJ5jASRgK+nem
	 GEeqSjFyaEbrl0d6xqzW2AFT+EpQ9StFGmE35hPXOzBfFxIcd/0qcljeDg4SJooJz4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=KLSX0cA9;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B5AB606A331
	for <printk@lists.linux.dev>; Thu, 10 Dec 2026 16:01:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B5AB606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=KLSX0cA9
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4ac109a8a12so1611666f8f.3
        for <printk@lists.linux.dev>; Thu, 10 Dec 2026 08:01:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796918507; x=1797523307; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xsyL1Es411xQBtWrzALaGJ6USL6Kr6aPHZ+rzXxBi5c=;
        b=KLSX0cA9oocjj5pS59LrhALEqsY3OYYtFIjW+I/mG2U3cQl9+wNWHm3d4ovfynfSu+
         nr1/kb96KxQ35orbdqOjW15x9nBV4nzTFceWwyWXsuc/KKon6Xzbcyw+hqfZKYH2vgYS
         4J4zAlr2i/jN9xc0kMKmWGG79whAbBLCkmHfGc2aT7s/YvZ+lLTAUPyM2B8cfYsKMLOp
         LHvcXAgZKEADIL8ScRlOTtGHBdLdt/eLvYlRvFDk/YasN5c+we41csTy3xIXMVYj7PlE
         hgYQ+NQV3GUxuAdcY0ZZab3wNx8xBXOe9jXNMiKMzxanGECQaLYnyHYKfem9KADQHOqS
         t2BQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796918507; x=1797523307;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xsyL1Es411xQBtWrzALaGJ6USL6Kr6aPHZ+rzXxBi5c=;
        b=sjF0YeIr1t0MyQd/S8oDgIdW2GlqBN8jOTgBGgo5nmGw2aOwvP+8V4/iNKVTcW76K5
         FiA6mCUOlZzAH1r5/brqVZs4en/XALKJrw1siJklye3NnUqZBYzHWGy+T1zaYTIQOmPH
         gmYpstS6btys6pw8Ndd+JDbwTbG2rLycdUi5Hc7UwGZ7ubsfA0PxD8cfjQ73n9wV7SHl
         k4d/LqLtQxel14fZw8rfgwz8c7ERLbcpfvYUz89mtH1e66rfWN5bpSUht8M+T3sNlpyH
         IfkjghMLydN4yBTGCLPUcY2lvV9Eh/j2RHZ5/FrIAqe4d0zYjiHAk7PSZp9BeB1A2lFa
         VaUg==
X-Forwarded-Encrypted: i=1; AL+hErFaLpHOYtBWhwWJhN+pP7YkqzM9TI58kEdFyMjPGn+5EDfY28p4gNTGbnHv9lPIkgk7gqTlmPE=@lists.linux.dev
X-Gm-Message-State: AB4q+uH6YiKg0nvLXimS2Ah0wra+q3zog5UVwVci/8AztPl/kDBBadF9
	4u2SOHd+OlEUOKPhA3VON0TDTiht3mgDGx6lYMfBujEk+PPwpqWpkoxuVv/UhIOV+h0=
X-Gm-Gg: AZFdTZfh5vXrk6z0Tja414B6K6s9l9ho4tspqlIg0BWoG5zI3NF4XNFpxXCOFL3dBG/
	eRy4Asr2DF3vHNnvqur9cUdvjzUMJMRAPdWKOKq+YL7KdnySVjJb2WrTr27f4mNEmaaM04EcI5k
	dkoT4NaRVVMpNLiFibUXy6cDJubAZsAnECIdd3sKh1uCc5TY/0ihBdCvEXpZl3lAxrjFqw2Demu
	CMeKAYbmu4TtE+rYZSaV/P5Si/XVDQLsCggf+rHIfqxYM6LlKAyAEGMnwQPq4u2KKf0OL+wC1/L
	lR9YuKb+SZ5GSv7q9RSXtKv/G72m1gghJ6J3rUHU+IQRZgEHqJiPprxDqZHkZqBnCZyMjsNKojT
	2p0ut0YSsznY5ydP/01PyWOjuUDI+T0L+YmII6Yr5biZ+CviqBidSgrrgTpfIKMSOJ55LgNQ0bD
	4W5K2p/V3QQrYT7WsYhPFkhxKUg4bIQVliURBjddocHiwpm9MPV156mTf/7y3g5wGSlzccudw3+
	BGIzkmua0inSirCTuwkKZ+zy8NUx9qMZqdywFgG35fWOLx3VeXJ4CqsPGHr8GcGH3/VBFC5bctr
	KUhVEzQdzOCtGFbc8ypr
X-Received: by 2002:a5d:558e:0:b0:4a7:150e:cfe5 with SMTP id ffacd0b85a97d-4e04a82ce95mr8813657f8f.42.1796918507182;
        Thu, 10 Dec 2026 08:01:47 -0800 (PST)
Received: from pathway ([176.114.240.130])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e02e188fb7sm14040213f8f.42.2026.12.10.08.01.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:01:46 -0800 (PST)
Date: Thu, 10 Dec 2026 17:01:44 +0100
From: Petr Mladek <pmladek@suse.com>
To: John Ogness <john.ogness@linutronix.de>
Cc: Chris Down <chris@chrisdown.name>, Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>, linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org,
	printk@lists.linux.dev, kernel-team@meta.com
Subject: Re: [PATCH] docs: filesystems: proc: Document the nbcon flag in
 /proc/consoles
Message-ID: <axrM6F6kueIpBHzl@pathway>
References: <5d391311830fcf3c9e6043b6c10e0b9371b987d3.1796838655.git.chris@chrisdown.name>
 <871p7pzbn8.fsf@jogness.linutronix.de>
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
In-Reply-To: <871p7pzbn8.fsf@jogness.linutronix.de>

On Thu 2026-12-10 11:19:31, John Ogness wrote:
> On 2026-12-09, Chris Down <chris@chrisdown.name> wrote:
> > Since commit c83a20662dd0 ("proc: Add nbcon support for
> > /proc/consoles"), /proc/consoles shows an N among the flags of an nbcon
> > console, but the table in proc.rst was never updated. Let's do so.
> >
> > --- a/Documentation/filesystems/proc.rst
> > +++ b/Documentation/filesystems/proc.rst
> > @@ -1670,8 +1670,8 @@ To see which character device lines are currently used for the system console
> >  /dev/console, you may simply look into the file /proc/consoles::
> >  
> >    > cat /proc/consoles
> > -  tty0                 -WU (ECp)       4:7
> > -  ttyS0                -W- (Ep)        4:64
> > +  ttyS0                -W- (EC N  a)    4:64
> 
> What example are you using where CON_PRINTBUFFER (p) is no longer set?

Great catch!

I have just seen it on my system with the command line:

nosplash earlycon=uart8250,io,0x3f8,115200 console=tty0 console=ttyS0,115200

It happens when there was a boot console registered:

void register_console(struct console *newcon)
{
[...]
	/*
	 * If we have a bootconsole, and are switching to a real console,
	 * don't print everything out again, since when the boot console, and
	 * the real console are the same physical device, it's annoying to
	 * see the beginning boot messages twice
	 */
	if (bootcon_registered &&
	    ((newcon->flags & (CON_CONSDEV | CON_BOOT)) == CON_CONSDEV)) {
		newcon->flags &= ~CON_PRINTBUFFER;
	}
[...]
}

Would you prefer to add the 'p' into the example, please?
Or is the patch OK after all?

> > +  tty0                 -WU (E   p  )    4:1
> >  

Best Regards,
Petr
