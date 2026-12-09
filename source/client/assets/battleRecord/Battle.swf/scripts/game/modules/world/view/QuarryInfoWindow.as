package game.modules.world.view
{
   import flash.display.DisplayObject;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import flash.text.TextFormat;
   import game.Environment;
   import game.data.MainData;
   import game.manager.AssetManager;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import game.modules.MenuInfo;
   import game.modules.user.UserBaseInfoGroup;
   import game.modules.vassal.proxy.ConquerVassalProxy;
   import game.modules.world.mediator.QuarryInfoWindowMediator;
   import game.modules.world.model.MineResInfo;
   import game.modules.world.utils.WordMapUtil;
   import game.modules.world.view.tips.MobilityTipsWindow;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.infoMC.TitleInfo;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.window.PopUpWindow;
   import mmo.utils.CountTimer;
   import mmo.utils.Guid;
   import mx.utils.StringUtil;
   import util.Globalization;
   import util.time.TimeManager;
   
   public class QuarryInfoWindow extends PopUpWindow
   {
      
      private var btnOccupation:Button;
      
      private var btnClose:Button;
      
      private var lblOutput:TitleInfo;
      
      private var lblguildName:TitleInfo;
      
      private var lblTimes:TitleInfo;
      
      private var _timers:CountTimer;
      
      private var lblName:TitleInfo;
      
      private var lblSaveTimes:TitleInfo;
      
      private var lblplunderPotectTime:TitleInfo;
      
      private var lblDesc:Label;
      
      private var lbl:Label;
      
      private var incomeTitleBg:UISkin;
      
      private var incomeTextBg:UISkin;
      
      private var lblIncome:Label;
      
      public var btnFree:Button;
      
      private var plunderPotectTimes:CountTimer;
      
      private var saveTimers:CountTimer;
      
      private var mData:MineResInfo;
      
      private var btnOpenGold:UISprite;
      
      private var btnPlunderResource:UISprite;
      
      private var openGoldPanel:UISprite;
      
      private var _btnProlong:UISprite;
      
      public function QuarryInfoWindow()
      {
         super(279,435);
         this.init();
         AppFacade.instance.registerMediator(new QuarryInfoWindowMediator(this));
      }
      
      private function init() : void
      {
         var lblll:Label = null;
         var textbg:UISkin = null;
         this.btnOccupation = new Button(Globalization.zhangling,null,80);
         addChild(this.btnOccupation);
         this.btnOccupation.x = 15;
         this.btnOccupation.y = 393;
         this.btnFree = new Button(Globalization.fangqi,null,80);
         this.btnFree.y = this.btnOccupation.y;
         this.btnFree.x = this.btnOccupation.x + 80;
         addChild(this.btnFree);
         this.btnClose = new Button(Globalization.guanbi,null,80);
         addChild(this.btnClose);
         this.btnClose.x = this.btnFree.x + 80;
         this.btnClose.y = this.btnOccupation.y;
         this.btnClose.addEventListener(MouseEvent.CLICK,function():void
         {
            close();
         });
         this.incomeTextBg = UIManager.getUISkin("text_bg");
         addChild(this.incomeTextBg);
         this.incomeTextBg.setSize(250,60);
         this.incomeTitleBg = UIManager.getUISkin("title_bg_2");
         addChild(this.incomeTitleBg);
         this.incomeTitleBg.width = 67;
         this.lblOutput = new TitleInfo(null,TextFormatLib.format_0xfff5ce_12px);
         this.lblTimes = new TitleInfo(null,TextFormatLib.format_0xfff5ce_12px);
         this.lblName = new TitleInfo(null,new TextFormat("Verdana",12,16774606,null,null,true));
         this.lblguildName = new TitleInfo(null,new TextFormat("Verdana",12,16774606,null,null,true));
         this.lblSaveTimes = new TitleInfo(null,TextFormatLib.format_0x00a8ff_12px);
         this.lblplunderPotectTime = new TitleInfo(null,TextFormatLib.format_0x00a8ff_12px);
         this.lblplunderPotectTime.infoW = this.lblguildName.infoW = this.lblSaveTimes.infoW = this.lblName.infoW = this.lblTimes.infoW = this.lblOutput.infoW = 250;
         addChild(this.lblOutput);
         addChild(this.lblTimes);
         addChild(this.lblName);
         addChild(this.lblSaveTimes);
         addChild(this.lblplunderPotectTime);
         addChild(this.lblguildName);
         this.incomeTextBg.x = this.incomeTitleBg.x = this.lblplunderPotectTime.x = this.lblguildName.x = this.lblOutput.x = this.lblTimes.x = this.lblName.x = this.lblSaveTimes.x = 5;
         this.lblOutput.y = 40;
         this.incomeTextBg.y = this.incomeTitleBg.y = this.lblOutput.y + 35;
         this.incomeTextBg.y = this.incomeTitleBg.y + 12;
         this.lblTimes.y = this.incomeTitleBg.y + 80;
         this.lblguildName.y = this.lblTimes.y + 35;
         this.lblName.y = this.lblguildName.y + 35;
         this.lblSaveTimes.y = this.lblName.y + 35;
         this.lblplunderPotectTime.y = this.lblSaveTimes.y + 35;
         lblll = new Label(Globalization.getString("Gl.200"),TextFormatLib.format_0xebce82_12px);
         addChild(lblll);
         lblll.y = this.incomeTitleBg.y + 2;
         lblll.x = 7;
         this.lblOutput.titleText = Globalization.changliang;
         this.lblTimes.titleText = Globalization.zhanglingshijian;
         this.lblName.titleText = Globalization.zhanglingzhe;
         this.lblSaveTimes.titleText = Globalization.baohushijian;
         this.lblguildName.titleText = Globalization.getString("Gl.114");
         this.lblplunderPotectTime.titleText = Globalization.getString("Gl.189");
         textbg = UIManager.getUISkin("text_bg");
         addChild(textbg);
         textbg.setSize(267,61);
         textbg.y = this.lblplunderPotectTime.y + 35;
         this.lblIncome = new Label("",TextFormatLib.format_0xFFB932_12px);
         this.lblIncome.multiline = true;
         this.lblIncome.mouseEnabled = false;
         this.lblIncome.htmlText = Globalization.getString("Gl.201");
         addChild(this.lblIncome);
         this.lblIncome.x = (textbg.width - this.lblIncome.width >> 1) + textbg.x;
         this.lblIncome.y = this.incomeTextBg.y + 18;
         this.lbl = new Label(Globalization.shuoming,TextFormatLib.format_0xFFB932_12px);
         addChild(this.lbl);
         this.lbl.x = (textbg.width - this.lbl.width >> 1) + textbg.x;
         this.lbl.y = textbg.y + 5;
         this.lblDesc = new Label("",TextFormatLib.format_0xfff5ce_12px);
         addChild(this.lblDesc);
         this.lblDesc.text = Globalization.getString("Globalization.272") + "\n" + Globalization.getString("Gl.115");
         this.lblDesc.multiline = true;
         this.lblDesc.mouseEnabled = false;
         this.lblDesc.x = (textbg.width - this.lblDesc.width >> 1) + textbg.x;
         this.lblDesc.y = this.lbl.y + 20;
         this.btnOpenGold = new UISprite();
         this.btnOpenGold.addChild(AssetManager.getObject("btnRes_gold") as DisplayObject);
         this.openGoldPanel = new UISprite();
         this.openGoldPanel.addChild(this.btnOpenGold);
         addChild(this.openGoldPanel);
         this._btnProlong = addChild(new UISprite()) as UISprite;
         this._btnProlong.x = 230;
         this._btnProlong.y = 166;
         this._btnProlong.addChild(AssetManager.getObject("btnRes_prolong") as DisplayObject);
         this.btnPlunderResource = new UISprite();
         this.btnPlunderResource.addChild(AssetManager.getObject("btnRes_rush") as DisplayObject);
         addChild(this.btnPlunderResource);
         this.openGoldPanel.y = 35;
         this.btnPlunderResource.y = this.openGoldPanel.y;
         this.btnPlunderResource.x = this.openGoldPanel.x = 210;
         this._timers = new CountTimer();
         this._timers.addEventListener(CountTimer.EVENT_TIMER,this.eventTimer);
         this._timers.addEventListener(CountTimer.EVENT_TIMERCOMPLETE,this.overTimer);
         this.openGoldPanel.x += 18;
         this.openGoldPanel.y += 25;
         this.btnPlunderResource.x += 18;
         this.btnPlunderResource.y += 25;
         this.saveTimers = new CountTimer();
         this.saveTimers.addEventListener(CountTimer.EVENT_TIMER,this.saveTimer);
         this.saveTimers.addEventListener(CountTimer.EVENT_TIMERCOMPLETE,this.saveTimerOver);
         this.plunderPotectTimes = new CountTimer();
         this.plunderPotectTimes.addEventListener(CountTimer.EVENT_TIMER,this.plunderPotectTimerEvent);
         this.plunderPotectTimes.addEventListener(CountTimer.EVENT_TIMERCOMPLETE,this.plunderPotectTimerEventOver);
         this.btnOccupation.addEventListener(MouseEvent.CLICK,this.clickbtnOccupation);
         this.btnFree.addEventListener(MouseEvent.CLICK,this.clickBtnFree);
         this.lblName.contentLbl.addEventListener(MouseEvent.CLICK,this.mouseClickName);
         this.lblguildName.contentLbl.addEventListener(MouseEvent.CLICK,this.mouseClickGuildName);
         this.lblName.contentLbl.buttonMode = true;
         this.lblguildName.contentLbl.buttonMode = true;
         this.btnOpenGold.addEventListener(MouseEvent.CLICK,this.clickGoldBtn);
         this.btnPlunderResource.addEventListener(MouseEvent.CLICK,this.clickPlunderResource);
         this._btnProlong.addEventListener(MouseEvent.CLICK,this.clickProlong);
      }
      
      private function mouseClickGuildName(param1:Event) : void
      {
         AppFacade.instance.sendNotification(NoticeConst.CS_GUILD_GETGUILDINFOBYID,this.mData.guild_id);
      }
      
      private function clickProlong(param1:Event) : void
      {
         if(WordMapUtil.isCanOpenGold(this.mData.occupyTime))
         {
            PopUpCenter.addPopUp(ProlongTime.NAME,new ProlongTime(this.mData.portid,this.getPageId(this.mData.portid,this.mData.pageId),this.mData.uid,this.mData.occupyTime),true,true);
         }
         else
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":StringUtil.substitute(Globalization.getString("world.2"),WordMapUtil.getCanOpenGoldTime()),
               "textFormat":TextFormatLib.format_0x00FF00_14px
            });
         }
      }
      
      private function clickGoldBtn(param1:Event) : void
      {
         var str:String;
         var okFun:Function = null;
         var event:Event = param1;
         okFun = function():void
         {
            AppFacade.instance.sendNotification(NoticeConst.CS_PORT_EXCAVATERESOURCE,[mData.portid,getPageId(mData.portid,mData.pageId),mData.uid]);
            close();
         };
         var msg:String = null;
         var data:XML = XmlManager.taojinXml.elements()[0];
         if(!WordMapUtil.checkOpenGoldTimeRange())
         {
            msg = StringUtil.substitute(Globalization.getString("Gl.198"),String(data.@startTime).substr(0,2) + ":" + String(data.@startTime).substr(2,2),String(data.@endTime).substr(0,2) + ":" + String(data.@endTime).substr(2,2));
         }
         if(!WordMapUtil.isCanOpenGold(this.mData.occupyTime))
         {
            return;
         }
         if(msg)
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":msg});
            return;
         }
         str = Globalization.getString("Gl.190");
         PopUpCenter.confirmWin(str,okFun,null,0,true);
      }
      
      private function clickPlunderResource(param1:Event) : void
      {
         var _loc2_:String = null;
         if(int(WordMapUtil.getSeaPortItem(this.mData.portid).@townId) != int(WordMapUtil.getSeaPortItem(MainData.getInstance().userData.curSeaPort).@townId))
         {
            _loc2_ = Globalization.getString("QuarryInfoWindow.1");
         }
         else if(this.mData.plunder_protect_time - TimeManager.getInstance().getTime() / 1000 > 0)
         {
            _loc2_ = Globalization.getString("Gl.191");
         }
         else if(WordMapUtil.plunder_cd - TimeManager.getInstance().getTime() / 1000 > 0)
         {
            _loc2_ = Globalization.getString("Gl.196");
         }
         if(_loc2_)
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":_loc2_,
               "textFormat":TextFormatLib.format_0x00FF00_14px
            });
            return;
         }
         AppFacade.instance.sendNotification(NoticeConst.CS_PORT_PLUNDERRESOURCE,[this.mData.portid,this.getPageId(this.mData.portid,this.mData.pageId),this.mData.uid]);
         close();
      }
      
      private function mouseClickName(param1:Event) : void
      {
         if(this.mData.userID == MainData.getInstance().userData.uid)
         {
            return;
         }
         var _loc2_:Array = [MenuInfo.SHOWINFO,MenuInfo.CHAT_PRIVATE,MenuInfo.ADDFRIEND,MenuInfo.SHIELD];
         UserBaseInfoGroup.instance.addUserBaseInfo(this.mData.userID,this.mData.playerName);
         var _loc3_:Point = this.localToGlobal(new Point(this.mouseX,this.mouseY));
         MenuInfo.show(_loc3_.x,_loc3_.y,this.mData.userID,_loc2_);
      }
      
      private function clickBtnFree(param1:MouseEvent) : void
      {
         var event:MouseEvent = param1;
         PopUpCenter.confirmWin(Globalization.getString("Globalization.271"),function():void
         {
            AppFacade.instance.sendNotification(NoticeConst.CS_PORT_GIVENUPRESOURCE,[mData.portid,getPageId(mData.portid,mData.pageId),mData.uid]);
            close();
         },null,0,true);
      }
      
      private function clickbtnOccupation(param1:MouseEvent) : void
      {
         var _loc3_:String = null;
         var _loc2_:ConquerVassalProxy = ConquerVassalProxy(AppFacade.instance.retrieveProxy(ConquerVassalProxy.NAME));
         var _loc4_:Number = TimeManager.getInstance().getTime();
         var _loc5_:int = Environment.conquerNeedMovement;
         if(_loc4_ >= this.mData.festivals_start_time && _loc4_ <= this.mData.festivals_end_time)
         {
            _loc5_ = 0;
         }
         if(MainData.getInstance().userData.cur_execution < _loc5_ && !MainData.getInstance().userData.resource_execution)
         {
            PopUpCenter.addPopUp(Guid.getUID(),new MobilityTipsWindow(),true,true);
            this.close();
            return;
         }
         if(this.mData.protect_time - TimeManager.getInstance().getTime() / 1000 > 0)
         {
            _loc3_ = Globalization.getString("Globalization.268");
         }
         else if(!_loc2_.formationHeroHasEnoughBloodPackage())
         {
            _loc3_ = Globalization.getString("Globalization.269");
            AppFacade.instance.sendNotification(NoticeConst.BLOOD_OVER);
         }
         else if(!MainData.getInstance().ownFormationsData.curFormationHasHero())
         {
            _loc3_ = Globalization.getString("Globalization.270");
         }
         if(_loc3_)
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":_loc3_,
               "textFormat":TextFormatLib.format_0x00FF00_14px
            });
            return;
         }
         AppFacade.instance.sendNotification(NoticeConst.CS_PORT_ATTACKRESOURCE,[this.mData.portid,this.getPageId(this.mData.portid,this.mData.pageId),this.mData.uid,_loc5_]);
         close();
      }
      
      private function getPageId(param1:int, param2:int) : int
      {
         var _loc3_:Array = XmlManager.seaPortConf[param1].@resGroup.split(",");
         return _loc3_.indexOf(param2.toString()) + 1;
      }
      
      private function overTimer(param1:Event) : void
      {
         var _loc2_:String = this._timers.nextTimeFormat;
         this.lblTimes.contentText = _loc2_ == "00:00:00" ? Globalization.getString("Globalization.266") : _loc2_;
      }
      
      private function plunderPotectTimerEvent(param1:Event) : void
      {
         this.lblplunderPotectTime.contentText = this.plunderPotectTimes.nextTimeFormat;
      }
      
      private function plunderPotectTimerEventOver(param1:Event) : void
      {
         this.lblplunderPotectTime.contentText = Globalization.getString("Gl.192");
      }
      
      private function saveTimer(param1:Event) : void
      {
         this.lblSaveTimes.contentText = this.saveTimers.nextTimeFormat;
      }
      
      private function saveTimerOver(param1:Event) : void
      {
         this.lblSaveTimes.contentText = Globalization.getString("Globalization.266");
      }
      
      private function eventTimer(param1:Event) : void
      {
         this.lblTimes.contentText = this._timers.nextTimeFormat;
      }
      
      private function clear() : void
      {
         this.lblOutput.contentText = "";
         this.lblTimes.contentText = "";
         this.lblSaveTimes.contentText = Globalization.getString("Globalization.266");
         this.lblplunderPotectTime.contentText = Globalization.getString("Gl.192");
      }
      
      override public function show(param1:Object) : void
      {
         this.clear();
         this.refreshData(param1);
         if(this.mData.is_excavate)
         {
            this.lblplunderPotectTime.contentText = Globalization.getString("Gl.192");
         }
         else
         {
            this.lblplunderPotectTime.contentText = Globalization.getString("world.8");
         }
      }
      
      public function refreshData(param1:Object) : void
      {
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         this._timers.stop();
         this.saveTimers.stop();
         this.plunderPotectTimes.stop();
         this.mData = param1 as MineResInfo;
         this.lblIncome.htmlText = StringUtil.substitute("    " + Globalization.getString("Gl.201"),WordMapUtil.getIncome(this.mData.resAtt,this.mData.portid),WordMapUtil.getIncomeGold(this.mData.resAtt,this.mData.portid));
         var _loc2_:String = StringUtil.substitute(Globalization.getString("Gl.199"),WordMapUtil.getCanOpenGoldTime());
         this.openGoldPanel.setToolTip(_loc2_,UISprite.CENTER_MIDDLE);
         if(Boolean(this.mData.userID) && Boolean(this.mData.userID == MainData.getInstance().userData.uid) && !this.mData.is_excavate)
         {
            this.openGoldPanel.visible = true;
         }
         else
         {
            this.openGoldPanel.visible = false;
         }
         var _loc3_:String = StringUtil.substitute(Globalization.getString("world.1"),WordMapUtil.getCanOpenGoldTime());
         this._btnProlong.setToolTip(_loc3_,UISprite.CENTER_MIDDLE);
         if(Boolean(this.mData.userID) && Boolean(this.mData.userID == MainData.getInstance().userData.uid) && !this.mData.gold_extend_count)
         {
            this._btnProlong.visible = true;
         }
         else
         {
            this._btnProlong.visible = false;
         }
         if(Boolean(this.mData.userID && this.mData.userID != MainData.getInstance().userData.uid) && Boolean(this.mData.is_excavate) && WordMapUtil.hasPlunder_count())
         {
            this.btnPlunderResource.visible = true;
         }
         else
         {
            this.btnPlunderResource.visible = false;
         }
         title = this.mData.resName;
         var _loc4_:XML = XmlManager.resConf[this.mData.pageId];
         this.lblOutput.contentText = _loc4_["@resAtt" + this.mData.uid].split(",")[0];
         if(this.mData.userID)
         {
            this.lblName.contentText = this.mData.playerName;
            _loc5_ = TimeManager.setTimezoneOffset(this.mData.due_time * 1000).time / 1000 - TimeManager.getInstance().getTime() / 1000;
            _loc6_ = this.mData.protect_time - TimeManager.getInstance().getTime() / 1000;
            _loc7_ = this.mData.plunder_protect_time - TimeManager.getInstance().getTime() / 1000;
            if(_loc5_ > 0)
            {
               this._timers.start(_loc5_);
            }
            if(_loc6_ > 0)
            {
               this.saveTimers.start(_loc6_);
            }
            if(_loc7_ > 0)
            {
               this.plunderPotectTimes.start(_loc7_);
            }
         }
         else
         {
            this.lblName.contentText = "";
         }
         if(this.mData.userID == MainData.getInstance().userData.uid)
         {
            this.btnOccupation.enabled = false;
            this.btnFree.enabled = true;
         }
         else
         {
            this.btnOccupation.enabled = true;
            this.btnFree.enabled = false;
         }
         if(this.mData.portid != MainData.getInstance().userData.curSeaPort)
         {
            this.btnOccupation.enabled = false;
         }
         this.lblguildName.contentText = this.mData.guild_name ? this.mData.guild_name : "";
      }
      
      override public function dispose() : void
      {
         this.saveTimers.removeEventListener(CountTimer.EVENT_TIMER,this.saveTimer);
         this.saveTimers.removeEventListener(CountTimer.EVENT_TIMERCOMPLETE,this.saveTimerOver);
         this._timers.removeEventListener(CountTimer.EVENT_TIMER,this.eventTimer);
         this._timers.removeEventListener(CountTimer.EVENT_TIMERCOMPLETE,this.overTimer);
         this._timers.stop();
         this.saveTimers.stop();
         this.plunderPotectTimes.stop();
         AppFacade.instance.removeMediator(QuarryInfoWindowMediator.NAME);
         super.dispose();
      }
      
      public function get timers() : CountTimer
      {
         return this._timers;
      }
      
      public function get btnProlong() : UISprite
      {
         return this._btnProlong;
      }
   }
}

