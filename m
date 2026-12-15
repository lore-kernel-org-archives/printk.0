Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797363869;
	b=UjJisjuDsZVZiTSYW3MIl01MRpCSEXALzg9a5A43iXCZbhwLOZ0opu73bTzUvFT2iR2M
	 P8jUcQH/lququK7M5tqz5cgjd/63jopcZQm6kGfRu8OB/KqgqtIozv//TXdQJFGYnJLWF
	 uhJk6oQvqfLn5bkGm5II22MKBqqMrBXxjlu6Cuf5NPJF6t3DHoNIfOA4E2x+eozLQ6ZHS
	 6bcArspOlF0Ht0d+AF0XirCBPJpZHZrGsDM3jhuw1RTi5/bNsChb4BWsp71aHgZ433LXA
	 /l5134IZ9cYGiCY72SomB06/7lzMzrSkjyp72EsVKXByuEzuiRFHCEze/CE7KEdTY2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797363869;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=WrCYdc8m4EZkdB/dzw8RyWEDZTyvylWwLVt+yaJ2zh8=;
	b=loLx5AKKS6jK/+sarDadidmLLwe+YTjz5XNoQGP3Oo2w1amN3DZmKPC4W7LRBxmXP9dh
	 ANUAIxUg+yE5s1QnYP7OJ+qcAPaMin8I0GTqf4usnjoM8gsX/0dw8tBlfazJiiDXdjeFE
	 tLEqTR0Cz9e7KJlHq0oBA/AfulweA5+en9Xt+CsUXaKxWu7C7HGQADCjD5IHsJuW9lX71
	 rIM3MopWo/nm1a6n1uKh4nFSUpmNwA2lCkorlxrugXQGR5KBmxo/J+irvl5ehwe0TF2y8
	 6zNKaIS/ahRU2z7VLF7QbRMmw0O+Jat0zXabiwmxABzd7y8Kbeh6g20NaG+UjgD3kEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=utHv0UjB;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8448606A689
	for <printk@lists.linux.dev>; Tue, 15 Dec 2026 19:44:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8448606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=utHv0UjB
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-490d59c3edaso781363f8f.1
        for <printk@lists.linux.dev>; Tue, 15 Dec 2026 11:44:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797363867; x=1797968667; darn=lists.linux.dev;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=WrCYdc8m4EZkdB/dzw8RyWEDZTyvylWwLVt+yaJ2zh8=;
        b=utHv0UjByNyMyegAzJHMW8A7ltPMGe5yqjxyl9B5PN458aZu8AEefWgwNl8FQWXo9Y
         HNLN+YDQdmubrmrVCelIOQvIsKP5aZsmBP6Mjxz2QXDu4otyInbO6f0n/2Qg7HK0Ly2W
         OyDQ+qi20VDcQVRGBFdcDZfeQIXNraVVXOx6g=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797363867; x=1797968667;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WrCYdc8m4EZkdB/dzw8RyWEDZTyvylWwLVt+yaJ2zh8=;
        b=2iYgF62XkZUHHrmxMdNwczeoRGTvOlckmHU+OEHgNzSiVoOSV5V/NjBl6j4VlMn4Jq
         an1iGn0XuDgE7FM08QukB9OLcHsx5M39XxP4YE/W6smapK2JwVu5FUHWLVmrVf4cwZRo
         GSIsYEUJ7U8NWDm3RBKF9KTyIQQKhAJHXdIH4TUJ1AVV/1dGvGKGcHwhGcqupQJm+4RH
         0E4GgIxa2SmU+uTO30uEP7ovL1Tvxz7Ve0t9EHLKbuDlkMxJgIXmnJjTs483vrzjFPlj
         714qSa9xJkayqCEVVusdf6udHTo1QiX/5EWijb2mk30w5Hu5HVDpYMXyf7EmHf01qnVE
         G0Zw==
X-Forwarded-Encrypted: i=1; AL+hErGCmVZ/2ReRfMMOZIhDBs17SIn8u4h0ZTnp97st6hixC4E71Dr4cJrDRHxhJ9Narw0WstPpjXY=@lists.linux.dev
X-Gm-Message-State: AB4q+uGJoDpIXGYK8QgCYyWCv4nah7MJOLMroVoaNyAg2xSGZheHt6vv
	Xj+WiAclZMRgkYy1pHfxPbaoETvJZUbmjthsw2ia8BSGNI+eUHAVUXU+nTdWEK/OccI=
X-Gm-Gg: AZFdTZfWwr3892FTB98SNghvOgizs/ORcKB+BtyVmATThrp6q17PLrHbxg/ydwqvZm9
	+Y4GMFjuUO7hU6aILTo9yvgKYgyBtjDlj+R6/wA7/9jawNURf8+9Tvk/hSESbGazYFX22Z0dD+j
	zsDTvcTqdqfha3u6xYgPfKObfVddi2gjYKfm7IDIhPKhc1dMkNVZErzdj/+Ouh6SfJRkvLUJEqm
	8IMWffuRzWcxZuvgxN4+Xvtqr4EXOUI1KboKyEpNxQg42i34XdNGK9Eh6vbRrtFrK36D8c/2bg6
	EJV90qMgndxrQr1ogZU1YO1bN6HqZFfVyRn0TRJ16X5OTne+MVGHQCdC43t4u5WSUamXsiCDlpc
	h0EoGUI6fgrpr8HlCFPB/FAmmPv8DN7VsNMmWJXiif9DMPdBXre10v8ogEzL5UMc1/r7pfky/lV
	dCHqrs5YyhRWoyAYIoU3/wBSTJkrhmx4erPuH2Fk3ucEFU9DLeI4186cCHtIW9yxtPi32jzccWo
	Rl+Qjxp0VBLrwOZNif87ZmzUtJAB0WKEsfSvSgsXC6CzIWcGSbyZxhv8Sn3SCCgKs955tTXubIx
	ON+fQytSaMsVsyUhhmsW2ex9tTMISB4TroKHxpewbin+BknR5KKDdN9PBqWPbaaMCSNo5NaN2n3
	DiCu2zl+/sxocR0CfOg8/nEJRsFNq/5pRcVrv8vpRgLP4Y3l9eAcqPSUt6pvZshQEG9xTA4+Yzs
	/UmmA4dt44mtzeFwLnt6ucwpl92RwN7rZSD+BEcMzlytYTElrIumd0RgxvToP3kGgqN8i0W/dii
	SnBnU5Ouq5xO5Kgaj3Lbo+Nda+MEjdWj1ROGMpZlmQ=
X-Received: by 2002:a05:6000:4508:b0:4e8:8dcf:f279 with SMTP id ffacd0b85a97d-4e905ca94bbmr5203353f8f.22.1797363867320;
        Tue, 15 Dec 2026 11:44:27 -0800 (PST)
Received: from localhost (host-87-1-29-97.retail.telecomitalia.it. [87.1.29.97])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5848b205sm563228f8f.1.2026.12.15.11.44.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 11:44:26 -0800 (PST)
Date: Tue, 15 Dec 2026 19:44:24 +0000
Message-ID: <9b72dfbf3f2482e0040b8a126ac51c8c0a522bab.1797363782.git.chris@chrisdown.name>
In-Reply-To: <cover.1797363782.git.chris@chrisdown.name>
References: <cover.1797363782.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH net-next v3 3/4] docs: netconsole: document console_name
To: Breno Leitao <leitao@debian.org>,
    Andrew Lunn <andrew+netdev@lunn.ch>,
    "David S. Miller" <davem@davemloft.net>,
    Eric Dumazet <edumazet@kernel.org>,
    Jakub Kicinski <kuba@kernel.org>,
    Paolo Abeni <pabeni@redhat.com>,
    Willem de Bruijn <willemb@google.com>,
    Jonathan Corbet <corbet@lwn.net>
Cc: Shuah Khan <shuah@kernel.org>,
    Shuah Khan <skhan@linuxfoundation.org>,
    Gustavo Luiz Duarte <gustavold@gmail.com>,
    Simon Horman <horms@kernel.org>,
    Randy Dunlap <rdunlap@infradead.org>,
    linux-kselftest@vger.kernel.org,
    netdev@vger.kernel.org,
    linux-doc@vger.kernel.org,
    linux-kernel@vger.kernel.org,
    pmladek@suse.com,
    john.ogness@linutronix.de,
    printk@lists.linux.dev,
    kernel-team@meta.com,
    Andy Shevchenko <andriy.shevchenko@intel.com>,
    sashiko-bot@kernel.org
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
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

Say that each target has a console of its own, called netcons_<index>,
and list console_name in the target parameter table as the way to find
the console of a target.

Signed-off-by: Chris Down <chris@chrisdown.name>
---
 Documentation/networking/netconsole.rst | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/Documentation/networking/netconsole.rst b/Documentation/networking/netconsole.rst
index 82b5d169d200..efb1ed6eff40 100644
--- a/Documentation/networking/netconsole.rst
+++ b/Documentation/networking/netconsole.rst
@@ -141,6 +141,7 @@ The interface exposes these parameters of a netconsole target to userspace:
 	transmit_errors       Number of packet send errors      (read-only)
 	ratelimit_interval_ms Rate limit interval, milliseconds (read-write)
 	ratelimit_burst       Messages allowed per interval     (read-write)
+	console_name          Name of this target's console     (read-only)
 	===================== ================================= ============
 
 local_ip is optional: if it is left unset, netconsole derives a source
@@ -148,6 +149,13 @@ address from the egress interface when the target is enabled. Writing any
 value to it, including 0.0.0.0, uses that value verbatim and disables the
 automatic selection.
 
+Each enabled target registers a console of its own, which /proc/consoles
+lists as `netcons_<index>`. The index has nothing to do with the name of the
+target, so read console_name to find the console of a target::
+
+ cat console_name
+ netcons_1
+
 The "enabled" attribute is also used to control whether the parameters of
 a target can be updated or not -- you can modify the parameters of only
 disabled targets (i.e. if "enabled" is 0). The two rate limit parameters
-- 
2.56.1

