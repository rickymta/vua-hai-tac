package game.modules.activity.view.mc.guildBattle
{
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.text.TextFieldAutoSize;
   import game.data.MainData;
   import game.data.serviceChallenge.GuildChallengeState;
   import game.data.serviceChallenge.ServiceChallengeState;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import game.modules.activity.dataVo.GuildMemberDataVo;
   import game.modules.activity.proxy.ActivityGuildProxy;
   import game.modules.activity.utils.ActivityUtils;
   import game.modules.serviceChallenge.ServiceWarUpdateFightInfoProxy;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.button.ImgButton;
   import mmo.ui.control.label.Label;
   import mmo.utils.CountTimer;
   import mx.utils.StringUtil;
   import util.ButtonBehavior;
   import util.Globalization;
   import util.time.TimeManager;
   
   public class GuildPlayerUI extends UISprite
   {
      
      private var _memberListUI:PlayerListUI;
      
      private var _bottomLayer:Sprite;
      
      private var _myStatusLayer:Sprite;
      
      private var _myInfo1:Label;
      
      private var _myInfo2:Label;
      
      private var _myInfo3:Label;
      
      private var _myInfo4:Label;
      
      private var _myFightCdLabel:Label;
      
      private var _cdBtn:ImgButton;
      
      private var _cdCountTimer:CountTimer;
      
      private var _updateFightLayer:Sprite;
      
      private var _winningLayer:Sprite;
      
      private var _updateFightInfoBtn:Button;
      
      private var _openWinningBtn:Button;
      
      public var adjustMemberBtn:Button;
      
      public var buyWinTimesFun:Function;
      
      public function GuildPlayerUI()
      {
         var myBg:UISkin;
         var myTitle:Label;
         var myTextBg:UISkin;
         var mySplit1:UISkin;
         var mySplit2:UISkin;
         var myLabel1:Label;
         var myLabel2:Label;
         var myLabel3:Label;
         var proxy:ActivityGuildProxy;
         var goldBg:UISkin = null;
         var periodId:int = 0;
         var xml:XML = null;
         var goldWinning:Label = null;
         super();
         this._memberListUI = new PlayerListUI();
         this.addChild(this._memberListUI);
         this._bottomLayer = new Sprite();
         this._bottomLayer.y = this._memberListUI.height + 4;
         this.addChild(this._bottomLayer);
         myBg = UIManager.getUISkin("pane_bg");
         myBg.setSize(480,92);
         this._bottomLayer.addChild(myBg);
         myTitle = new Label(Globalization.getString("guildChallenge.11"),TextFormatLib.format_0xebce82_12px);
         myTitle.x = 110;
         myTitle.y = 2;
         this._bottomLayer.addChild(myTitle);
         this._myStatusLayer = new Sprite();
         this._myStatusLayer.x = 18;
         this._myStatusLayer.y = 22;
         this._bottomLayer.addChild(this._myStatusLayer);
         myTextBg = UIManager.getUISkin("text_bg_2");
         myTextBg.setSize(236,23);
         this._myStatusLayer.addChild(myTextBg);
         mySplit1 = UIManager.getUISkin("split_vertical_short");
         mySplit1.x = 70;
         mySplit1.height = 46;
         this._myStatusLayer.addChild(mySplit1);
         mySplit2 = UIManager.getUISkin("split_vertical_short");
         mySplit2.x = 160;
         mySplit2.height = 46;
         this._myStatusLayer.addChild(mySplit2);
         myLabel1 = new Label(Globalization.getString("guildChallenge.9"),TextFormatLib.format_0xffed89_12px);
         myLabel1.x = 8;
         myLabel1.y = 2;
         myLabel1.width = 70;
         myLabel1.autoSize = TextFieldAutoSize.CENTER;
         this._myStatusLayer.addChild(myLabel1);
         this._myInfo1 = new Label("",TextFormatLib.format_0xffb932_12px);
         this._myInfo1.x = 8;
         this._myInfo1.y = 24;
         this._myInfo1.width = 70;
         this._myInfo1.autoSize = TextFieldAutoSize.CENTER;
         this._myStatusLayer.addChild(this._myInfo1);
         myLabel2 = new Label(Globalization.getString("battle.43"),TextFormatLib.format_0xffed89_12px);
         myLabel2.x = 74;
         myLabel2.y = myLabel1.y;
         myLabel2.width = 90;
         myLabel2.autoSize = TextFieldAutoSize.CENTER;
         this._myStatusLayer.addChild(myLabel2);
         this._myInfo2 = new Label("",TextFormatLib.format_0xffb932_12px);
         this._myInfo2.x = 74;
         this._myInfo2.y = this._myInfo1.y;
         this._myInfo2.width = 90;
         this._myInfo2.autoSize = TextFieldAutoSize.CENTER;
         this._myStatusLayer.addChild(this._myInfo2);
         myLabel3 = new Label(Globalization.getString("user.74"),TextFormatLib.format_0xffed89_12px);
         myLabel3.x = 164;
         myLabel3.y = myLabel1.y;
         myLabel3.width = 70;
         myLabel3.autoSize = TextFieldAutoSize.CENTER;
         this._myStatusLayer.addChild(myLabel3);
         this._myInfo3 = new Label("",TextFormatLib.format_0xffb932_12px);
         this._myInfo3.x = 164;
         this._myInfo3.y = this._myInfo1.y;
         this._myInfo3.width = 70;
         this._myInfo3.autoSize = TextFieldAutoSize.CENTER;
         this._myStatusLayer.addChild(this._myInfo3);
         this._updateFightInfoBtn = new Button(Globalization.getString("ServiceChallenge.37"),null,90,UIManager.getMultiUISkin("button_big"));
         this._updateFightInfoBtn.x = 296;
         this._updateFightInfoBtn.y = 24;
         this._bottomLayer.addChild(this._updateFightInfoBtn);
         this._updateFightInfoBtn.addEventListener(MouseEvent.CLICK,this.onClickUpdateFight);
         this._openWinningBtn = new Button(Globalization.getString("guildChallenge.12"),null,90,UIManager.getMultiUISkin("button_big"));
         this._openWinningBtn.x = 296;
         this._openWinningBtn.y = 54;
         this._bottomLayer.addChild(this._openWinningBtn);
         this._openWinningBtn.enabled = false;
         this._openWinningBtn.addEventListener(MouseEvent.CLICK,this.onClickWinningBtn);
         proxy = AppFacade.instance.retrieveProxy(ActivityGuildProxy.NAME) as ActivityGuildProxy;
         if(proxy.isPresent)
         {
            this.adjustMemberBtn = new Button(Globalization.getString("guildChallenge.13"),null,90,UIManager.getMultiUISkin("button_big"));
            this.adjustMemberBtn.x = 480 - this.adjustMemberBtn.width >> 1;
            this.adjustMemberBtn.y = 94;
            this._bottomLayer.addChild(this.adjustMemberBtn);
         }
         if(MainData.getInstance().guildChallengeData.is_player)
         {
            this._updateFightLayer = new Sprite();
            this._updateFightLayer.x = 390;
            this._updateFightLayer.y = 22;
            this._bottomLayer.addChild(this._updateFightLayer);
            this._myFightCdLabel = new Label("",TextFormatLib.format_verdana_0xff0000_12px);
            this._myFightCdLabel.x = 4;
            this._myFightCdLabel.y = 6;
            this._updateFightLayer.addChild(this._myFightCdLabel);
            this._cdBtn = new ImgButton(UIManager.getMultiUISkin("btn_CD"));
            this._cdBtn.x = 69;
            this._cdBtn.y = 8;
            this._updateFightLayer.addChild(this._cdBtn);
            this._cdBtn.visible = false;
            this._cdBtn.addEventListener(MouseEvent.CLICK,this.onClickClearCd);
            this._cdCountTimer = new CountTimer();
            this._cdCountTimer.addEventListener(CountTimer.EVENT_TIMER,this.onCountTimer);
            this._cdCountTimer.addEventListener(CountTimer.EVENT_TIMERCOMPLETE,this.onCountTimerComplete);
            this._winningLayer = new Sprite();
            this._winningLayer.x = 390;
            this._winningLayer.y = 55;
            this._bottomLayer.addChild(this._winningLayer);
            goldBg = UIManager.getUISkin("gold");
            goldBg.x = 8;
            goldBg.y = 6;
            this._winningLayer.addChild(goldBg);
            periodId = MainData.getInstance().guildChallengeData.id;
            xml = XmlManager.getXml("guildConquest").children().(@id == periodId)[0];
            goldWinning = new Label(String(xml.@buyWinningCost),TextFormatLib.format_verdana_0xFFF600_12px);
            goldWinning.x = 30;
            goldWinning.y = 4;
            this._winningLayer.addChild(goldWinning);
         }
         else
         {
            this._updateFightInfoBtn.enabled = false;
            this._openWinningBtn.enabled = false;
         }
      }
      
      private function onClickUpdateFight(param1:MouseEvent) : void
      {
         var _loc2_:Number = TimeManager.getInstance().getTime();
         var _loc3_:Number = MainData.getInstance().guildChallengeData.update_fmt_time;
         if(_loc3_ - _loc2_ > 0)
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("guildChallenge.39"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return;
         }
         AppFacade.instance.sendNotification(NoticeConst.CS_GUILDSERVICEWAR_UPDATEUSERFIGHTINFO);
      }
      
      private function onClickWinningBtn(param1:MouseEvent) : void
      {
         var proxy:ServiceWarUpdateFightInfoProxy;
         var distanceTime:int;
         var stateData:Array;
         var xml:XML;
         var periodId:int = 0;
         var curState:String = null;
         var event:MouseEvent = param1;
         periodId = MainData.getInstance().guildChallengeData.id;
         curState = GuildChallengeState.getCurWholeProgressState(periodId);
         if(curState == GuildChallengeState.STATE_SIGN_BETWEEN_SELECT || curState == GuildChallengeState.STATE_SIGN || curState == GuildChallengeState.STATE_SELECT)
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("guildChallenge.41"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return;
         }
         proxy = AppFacade.instance.retrieveProxy(ServiceWarUpdateFightInfoProxy.NAME) as ServiceWarUpdateFightInfoProxy;
         distanceTime = int(proxy.guildWarDistanceFromStartTime()[1]);
         stateData = proxy.guildWarCurTimeCanUpdateFightInfo(distanceTime);
         if(stateData[0] != 1)
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("guildChallenge.40"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return;
         }
         xml = XmlManager.getXml("guildConquest").children().(@id == periodId)[0];
         if(int(xml.@buyWinningCost) > MainData.getInstance().userData.gold_num)
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("guildChallenge.36"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return;
         }
         this.buyWinTimesFun && this.buyWinTimesFun(int(xml.@buyWinningCost));
      }
      
      private function onClickClearCd(param1:MouseEvent) : void
      {
         var periodId:int = 0;
         var xml:XML = null;
         var event:MouseEvent = param1;
         periodId = MainData.getInstance().guildChallengeData.id;
         xml = XmlManager.getXml("guildConquest").children().(@id == periodId)[0];
         if(int(xml.@cd_cost) > MainData.getInstance().userData.gold_num)
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("explore.84"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return;
         }
         PopUpCenter.confirmWin(StringUtil.substitute(Globalization.getString("guildChallenge.37"),int(xml.@cd_cost)),function():void
         {
            AppFacade.instance.sendNotification(NoticeConst.CS_GUILDSERVICEWAR_CLEARCD,int(xml.@cd_cost));
         },null,0,true);
      }
      
      private function onCountTimerComplete(param1:Event) : void
      {
         var _loc2_:ServiceWarUpdateFightInfoProxy = null;
         var _loc3_:int = 0;
         var _loc4_:Array = null;
         if(this._myFightCdLabel)
         {
            _loc2_ = AppFacade.instance.retrieveProxy(ServiceWarUpdateFightInfoProxy.NAME) as ServiceWarUpdateFightInfoProxy;
            _loc3_ = int(_loc2_.guildWarDistanceFromStartTime()[1]);
            _loc4_ = _loc2_.guildWarCurTimeCanUpdateFightInfo(_loc3_);
            if(_loc4_[0] == 1)
            {
               this._myFightCdLabel.text = Globalization.getString("guildChallenge.15");
            }
            else
            {
               this._myFightCdLabel.text = "";
            }
         }
         if(this._cdBtn)
         {
            this._cdBtn.visible = false;
         }
      }
      
      private function onCountTimer(param1:Event) : void
      {
         this._myFightCdLabel.text = String(this._cdCountTimer.nextTimeFormat);
      }
      
      public function setPlayerData(param1:Array) : void
      {
         var _loc2_:GuildMemberDataVo = null;
         var _loc3_:int = 0;
         this._memberListUI.pageBtn.totalPage = Math.ceil(param1.length / ActivityUtils.LIST_NUM);
         this._memberListUI.updateListData(param1);
         if(MainData.getInstance().guildChallengeData.is_player)
         {
            for each(_loc2_ in param1)
            {
               if(_loc2_.uid == MainData.getInstance().userData.uid)
               {
                  _loc3_ = param1.indexOf(_loc2_);
                  _loc3_ += 1;
                  this._myInfo1.text = String(_loc3_);
                  this._myInfo2.text = _loc2_.uname;
                  this._myInfo3.text = String(_loc2_.fightNumber);
                  break;
               }
            }
         }
         else
         {
            this._myInfo1.text = Globalization.getString("guildChallenge.34");
            this._myInfo2.text = MainData.getInstance().userData.uname;
            this._myInfo3.text = String(MainData.getInstance().groupData.allHeroesfightingCapacity);
         }
      }
      
      public function setFightCd() : void
      {
         var _loc4_:ServiceWarUpdateFightInfoProxy = null;
         var _loc5_:int = 0;
         var _loc6_:Array = null;
         var _loc1_:Number = TimeManager.getInstance().getTime();
         var _loc2_:Number = MainData.getInstance().guildChallengeData.update_fmt_time;
         var _loc3_:Number = _loc2_ - _loc1_ <= 0 ? 0 : int((_loc2_ - _loc1_) / 1000);
         if(_loc3_ == 0)
         {
            this._cdCountTimer && this._cdCountTimer.stop();
            if(this._myFightCdLabel)
            {
               _loc4_ = AppFacade.instance.retrieveProxy(ServiceWarUpdateFightInfoProxy.NAME) as ServiceWarUpdateFightInfoProxy;
               _loc5_ = int(_loc4_.guildWarDistanceFromStartTime()[1]);
               _loc6_ = _loc4_.guildWarCurTimeCanUpdateFightInfo(_loc5_);
               if(_loc6_[0] == 1)
               {
                  this._myFightCdLabel.text = Globalization.getString("guildChallenge.15");
               }
               else
               {
                  this._myFightCdLabel.text = "";
               }
            }
            if(this._cdBtn)
            {
               this._cdBtn.visible = false;
            }
         }
         else
         {
            this._cdCountTimer && this._cdCountTimer.start(_loc3_);
            if(this._cdBtn)
            {
               this._cdBtn.visible = true;
            }
         }
      }
      
      public function updateWinning() : void
      {
         var periodId:int;
         var curState:String;
         var curProcess:String;
         var winningTime:Number = NaN;
         var xml:XML = null;
         var promoteTimeArr:Array = null;
         var prevPromoteEndTime:Number = NaN;
         var btnEnable:Boolean = false;
         var btnTips:String = null;
         if(MainData.getInstance().guildChallengeData.is_player == 0)
         {
            this._openWinningBtn.enabled = false;
            return;
         }
         this._openWinningBtn.enabled = true;
         winningTime = MainData.getInstance().guildChallengeData.max_win_time;
         periodId = MainData.getInstance().guildChallengeData.id;
         curState = GuildChallengeState.getCurWholeProgressState(periodId);
         curProcess = GuildChallengeState.getPromoteProcessState(periodId);
         xml = XmlManager.getXml("guildConquest").children().(@id == periodId)[0];
         promoteTimeArr = xml.@promoted_time.split(",");
         prevPromoteEndTime = 0;
         if(curProcess == GuildChallengeState.STATE_8)
         {
            prevPromoteEndTime = ServiceChallengeState.parseStringToTime(promoteTimeArr[0].split("|")[1]).time;
         }
         else if(curProcess == GuildChallengeState.STATE_4)
         {
            prevPromoteEndTime = ServiceChallengeState.parseStringToTime(promoteTimeArr[1].split("|")[1]).time;
         }
         else if(curProcess == GuildChallengeState.STATE_2)
         {
            prevPromoteEndTime = ServiceChallengeState.parseStringToTime(promoteTimeArr[2].split("|")[1]).time;
         }
         else if(curProcess == GuildChallengeState.STATE_1)
         {
            prevPromoteEndTime = ServiceChallengeState.parseStringToTime(promoteTimeArr[3].split("|")[1]).time;
         }
         btnEnable = winningTime > prevPromoteEndTime ? false : true;
         ButtonBehavior.setBtnStatus(this._openWinningBtn,btnEnable);
         btnTips = Globalization.getString("guildChallenge.41");
         if(curState == GuildChallengeState.STATE_PROMOTION)
         {
            btnTips = btnEnable ? Globalization.getString("guildChallenge.42") : Globalization.getString("guildChallenge.43");
         }
         this._openWinningBtn.setToolTip(btnTips,UISprite.RIGHT_BOTTOM);
         if(this._winningLayer)
         {
            this._winningLayer.visible = winningTime <= prevPromoteEndTime;
         }
      }
   }
}

