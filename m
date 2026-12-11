Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797014060;
	b=o/p5ZD9rjlIB+2FUs4eCFtoI9VpjHhD0lTIKPhHZ/mPujpShNxttyXBOZ+uYp/+3T0K2
	 Y60n6q3/4EnhytxZ7FOJQaN7/5gBBfoMz1gK/hVhyoD3j8HlYGN2JlnnSianVOBPr/7Yv
	 k3TN23dXQN8q316UKtaV/NpDeFSBYYcsqxB3gEBaB5Gbl6U/bYoXR3kmv7v+sE6svgDEp
	 tI3weypXW73dT5Fgu57xVIxYIu1HP5Bqo+EDIuDf/jyrnIygKSRCnUZ2cPLrieIgMFnxM
	 VXylsoIha//kaNi3K6ELupFB5fXwDn0Lr9KGm+NkSAp+WVDr+BOF9meaml7Xp9nQR7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797014060;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=6XesfEIcIIXYF2Aeo8TaDKLQvUL2uX/vbH5wQlnZH/Y=;
	b=zIp5Izjw3z60k4ZUrgFJ1YB1N37qlvOCN9VvVYKdeXcfqYg9H2BNhqJK6Z5+Bw4u0SOh
	 kEPZTCTmDVGAjFmZzzQIn6JBgF4kpckQQ5rq3qF1nGDL/1PdR5rDEJPB0MEiLb8Eudig2
	 /beI3N3V/LP11UP4mCmq5f7PLgsIRyuwdi3La4qt+wQECkTOXYDYZDKjJfiFLG01ZmZ7p
	 KSjQTHmwu62H6OrjRe+S6YuVqllU4OMB6OIafe5LBQs0yQzDAgkQ9VMrZfA29mYneqbdP
	 4FbA2JuJDrmyscAaMOPVdin4aQZpCW134QS9i3KiqO2B6l1YzzMtKM7r6CSuvfKTsSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=I5fkJRlU;
	arc=none smtp.remote-ip=209.85.128.175
Received: from mail-yw1-f175.google.com (mail-yw1-f175.google.com [209.85.128.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74E6F606A691
	for <printk@lists.linux.dev>; Fri, 11 Dec 2026 18:34:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74E6F606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=I5fkJRlU
Received: by mail-yw1-f175.google.com with SMTP id 00721157ae682-8b335eeb340so12577267b3.0
        for <printk@lists.linux.dev>; Fri, 11 Dec 2026 10:34:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797014059; x=1797618859; darn=lists.linux.dev;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=6XesfEIcIIXYF2Aeo8TaDKLQvUL2uX/vbH5wQlnZH/Y=;
        b=I5fkJRlUHlvin2FTgbVwkdrUyyPnKohevctVeeKO/Q3VGF9O/Vz1ad1QqbxygA2kIK
         OKDrqWrmX47bgCAxGt0iaR1+jMGj6MlOYuHSGqUTb1Nvx8bW03kNe8a+IJUoclOCxXEv
         ehrxTTXPhHqrvgP9rPW3Hf4mBPdBegLP0cDqA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797014059; x=1797618859;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6XesfEIcIIXYF2Aeo8TaDKLQvUL2uX/vbH5wQlnZH/Y=;
        b=fymntpRTWqnO59EaJhhwEUwVgVMBrnTlXhBZ+d4YNmTEBi+PaX63jL1wwaBCM4HMqg
         YkkOsgg7YUbwjmWp/L1R9hN83kIuN427u/kftXEteov35xBfID5gFc7AuewQM6mqjhZS
         LKdQOugND8SCw00szV2yy1UToY3QVyYBFG4aFDQR09rkQJVnSND9UcdwTDAXoIsxp/JP
         DJzm2JVGtnkkcgLUdiDIOEQqI4qXr06+8vG8bO5CDAM0ME+iay5FGLuzT1Xwb146xdDT
         Hy6/nIpKqxrJwpMcElkrznXaEm80igkDk2KXRpVcVE5+iWDUsixoHqlilhtE6h8gEG/g
         okgg==
X-Forwarded-Encrypted: i=1; AL+hErEFOeFOFFSOhU9TnbzseA3kWS/9u9NsvRJ7wuoC/qZQB8e4VUBNoFljDl98aC48LhbCEdfs4RA=@lists.linux.dev
X-Gm-Message-State: AB4q+uE3b4VReMWqQFa9z4ZqL6i6XKyLy7gZGJQ0NKhaZBA/U1d5Y/Mm
	Y4RZPaFfsJoRaxtijOkrX0xUvZpVXyVdd5d4Cmn7mDogd4jwy6gV2XMTqr2ZQtBYzyw=
X-Gm-Gg: AZFdTZc7YorrdmDzbYQ0rZKg1vUr/zcjTeMVnZr6BqIJapoTFkyl6MCmENlBd8RMZmL
	cUw3SYnhZmPaKS4BO1DFseUfP8knBf05tuGSqkL7RTyPXMLsygltwjeuN1Iib7Pn0+cuW7ChgHu
	oqILXimJaMu/fybTGuWEBTI+bjfOYImqmMU3YfOYUx631LyFG/7VXX97blJ2oB4VeIrzl4JqPdL
	wKeDzZt+HQ5GMej6UJ+UZkdV+QmhAPzS9s+aYUp3d58Koag70elfAs7gbxjVhsddReD/bAgNZfU
	rmeBV+dYSNd9wJ5zpY2SJhtr3JF9cCjqqh5VqeJBadN4P3GWhR1NCeh54LMaMbQ6slonaDDp1RX
	zWqsYjgPTQuikQj/N/BP7W8tIDEgzRJPZUVvqNIgbea8S6VvB6aSjA+xuXfc1BOzu40VvMYGRaf
	Jch9CX4uuKFmfATFC79g/JOlF/6138WVjXkkv23R9lJHk4ROISrt+v3e1xk07pomUBrKbuOgQvh
	6obrEuKTgKYQj65a/k7XM8G/lfS+QKzyztm3XSATM+iHt0W8VwIMy5XFa9HEctBeGExPYcEAj2P
	86R/WXtRMO8EGMxrw9n04zId8fPXeP/U5QJqnfQtF9ng1GUMC9oIPbeXbVlWY3IMuNeEWDBqHoV
	yOgMXqi5fI6Q4dbbDw+ZAgxRzXh603/HUm8UxPgGyMRZFEGU0OfTxLhKcMlbXoGkNFHUL+xIdPA
	3SsFuKzN1AHWWRvy0Jlr+cL7YIZfRr8GN1l9tHv45jdSOWgikFziPQyMS76G6G+YOad8dzFTIx7
	aCZcU9xbOq1mWtmMS8=
X-Received: by 2002:a05:690c:6608:b0:8b4:ef8d:88a9 with SMTP id 00721157ae682-8b75e9ab039mr15737117b3.12.1797014059457;
        Fri, 11 Dec 2026 10:34:19 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b75ec101cesm13872807b3.40.2026.12.11.10.34.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 10:34:18 -0800 (PST)
Date: Fri, 11 Dec 2026 13:34:17 -0500
Message-ID: <1de6ae907b4376064c17eb9220b0de395baa4e25.1797013080.git.chris@chrisdown.name>
In-Reply-To: <cover.1797013080.git.chris@chrisdown.name>
References: <cover.1797013080.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v2 2/2] docs: filesystems: proc: Clarify the p flag in
 /proc/consoles
To: Jonathan Corbet <corbet@lwn.net>
Cc: Shuah Khan <skhan@linuxfoundation.org>,
    Randy Dunlap <rdunlap@infradead.org>,
    linux-doc@vger.kernel.org,
    linux-kernel@vger.kernel.org,
    linux-fsdevel@vger.kernel.org,
    Petr Mladek <pmladek@suse.com>,
    John Ogness <john.ogness@linutronix.de>,
    printk@lists.linux.dev,
    kernel-team@meta.com,
    Andy Shevchenko <andriy.shevchenko@intel.com>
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

The current description doesn't say what CON_PRINTBUFFER does. The flag
makes a console replay the existing printk backlog when it is
registered, and register_console() clears it on the preferred console if
a boot console was already registered, which is why p can be absent.
Describe the behaviour instead.

Suggested-by: John Ogness <john.ogness@linutronix.de>
Signed-off-by: Chris Down <chris@chrisdown.name>
---
 Documentation/filesystems/proc.rst | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/Documentation/filesystems/proc.rst b/Documentation/filesystems/proc.rst
index 1afa607a2152..fed07ca3263c 100644
--- a/Documentation/filesystems/proc.rst
+++ b/Documentation/filesystems/proc.rst
@@ -1686,7 +1686,7 @@ The columns are:
 |                    | * C = it is preferred console                         |
 |                    | * B = it is primary boot console                      |
 |                    | * N = it is an nbcon console                          |
-|                    | * p = it is used for printk buffer                    |
+|                    | * p = it replays printk backlog on registration       |
 |                    | * b = it is not a TTY but a Braille device            |
 |                    | * a = it is safe to use when cpu is offline           |
 +--------------------+-------------------------------------------------------+
-- 
2.56.1

