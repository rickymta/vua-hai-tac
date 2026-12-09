package Sweepstakes.view
{
   import Sweepstakes.mediator.SweepstakeMediator;
   import flash.events.MouseEvent;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.button.ImgButton;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.window.PopUpWindow;
   import mx.utils.StringUtil;
   import util.Globalization;
   import util.ModelUtilities;
   
   public class SweepstakesPanel extends PopUpWindow
   {
      
      public var exchangeBtn:Button;
      
      public var myGains:Label;
      
      public var allBlow:ImgButton;
      
      public var another:ImgButton;
      
      public var batchBtn:ImgButton;
      
      public var gameOne:SweepGameOne;
      
      public var gameTwo:SweepGameTwo;
      
      public var jifenWan:int;
      
      public var freeTimes:int;
      
      public var goldTimes:int;
      
      public var index:int;
      
      private var guaText:Label;
      
      public var itemLook:Button;
      
      public var huodong:Label;
      
      public function SweepstakesPanel(param1:int = 100, param2:int = 100)
      {
         var _loc3_:UISkin = null;
         super(715,490);
         this.setTitleImageData(UIManager.getUISkin("guagualeTitle").bitmapData,-38);
         this.huodong = new Label("",TextFormatLib.format_0xe5dc74_14px,[FilterLib.glow_0x272727]);
         this.huodong.x = 10;
         this.huodong.y = 30;
         this.addChild(this.huodong);
         _loc3_ = UIManager.getUISkin("group_bg");
         _loc3_.setSize(388,415);
         _loc3_.x = 10;
         _loc3_.y = 55;
         this.addChild(_loc3_);
         var _loc4_:UISkin = UIManager.getUISkin("train_bg");
         _loc4_.setSize(370,389);
         _loc4_.x = 20;
         _loc4_.y = 65;
         this.addChild(_loc4_);
         _loc3_ = UIManager.getUISkin("littleBg");
         _loc3_.setSize(367,380);
         _loc3_.x = 20;
         _loc3_.y = 70;
         this.addChild(_loc3_);
         this.gameOne = new SweepGameOne();
         this.gameOne.x = 20;
         this.gameOne.y = 30;
         this.addChild(this.gameOne);
         this.gameTwo = new SweepGameTwo();
         this.gameTwo.x = 20;
         this.gameTwo.y = 30;
         this.addChild(this.gameTwo);
         var _loc5_:UISkin = UIManager.getUISkin("group_bg");
         _loc5_.setSize(300,415);
         _loc5_.x = 403;
         _loc5_.y = 55;
         this.addChild(_loc5_);
         _loc3_ = UIManager.getUISkin("train_bg");
         _loc3_.setSize(279,220);
         _loc3_.x = 413;
         _loc3_.y = 65;
         this.addChild(_loc3_);
         var _loc6_:Label = new Label(Globalization.getString("sweepStakes.10"),TextFormatLib.format_0xe5dc74_13px,[FilterLib.glow_0x272727]);
         _loc6_.x = 430;
         _loc6_.y = 73;
         this.addChild(_loc6_);
         this.guaText = new Label("",TextFormatLib.format_0xe5dc74_13px,[FilterLib.glow_0x272727]);
         this.guaText.x = 440;
         this.guaText.y = 93;
         this.guaText.wordWrap = true;
         this.guaText.multiline = true;
         this.guaText.width = 240;
         this.addChild(this.guaText);
         this.allBlow = new ImgButton(UIManager.getMultiUISkin("quanSweepStakeBtn"));
         this.allBlow.x = 490;
         this.allBlow.y = 295;
         this.allBlow.visible = false;
         this.addChild(this.allBlow);
         this.another = new ImgButton(UIManager.getMultiUISkin("ChangeOther"));
         this.another.x = 410 + 15;
         this.another.y = 295;
         this.addChild(this.another);
         this.batchBtn = new ImgButton(UIManager.getMultiUISkin("batchSweepStakeBtn"));
         this.batchBtn.x = 510;
         this.batchBtn.y = 295;
         this.addChild(this.batchBtn);
         this.itemLook = new Button("",TextFormatLib.format_0xFFB932_12px_songti,80,UIManager.getMultiUISkin("wantedLookAwardBtn"));
         this.itemLook.x = 610;
         this.itemLook.y = 295;
         this.addChild(this.itemLook);
         this.itemLook.addEventListener(MouseEvent.CLICK,this.itemLookHandler);
         var _loc7_:UISkin = UIManager.getUISkin("train_bg");
         _loc7_.setSize(277,78);
         _loc7_.x = 413;
         _loc7_.y = 375;
         this.addChild(_loc7_);
         this.exchangeBtn = new Button(Globalization.getString("sweepStakes.13"),TextFormatLib.format_0xFFB932_12px_songti,80,UIManager.getMultiUISkin("button_big"));
         this.exchangeBtn.x = 512;
         this.exchangeBtn.y = 418;
         this.addChild(this.exchangeBtn);
         var _loc8_:Label = new Label(Globalization.getString("sweepStakes.14"),TextFormatLib.format_0xFFB932_14px_center,[FilterLib.glow_0x272727]);
         _loc8_.x = 476;
         _loc8_.y = 387;
         this.addChild(_loc8_);
         var _loc9_:UISkin = UIManager.getUISkin("text_bg_11");
         _loc9_.x = 546;
         _loc9_.y = 387;
         _loc9_.setSize(80,18);
         this.addChild(_loc9_);
         this.myGains = new Label("",TextFormatLib.format_0xFFB932_14px_center,[FilterLib.glow_0x272727]);
         this.myGains.x = 546;
         this.myGains.y = 387;
         this.myGains.autoSize = "center";
         this.myGains.width = 80;
         this.addChild(this.myGains);
         AppFacade.instance.registerMediator(new SweepstakeMediator(this));
      }
      
      private function itemLookHandler(param1:MouseEvent) : void
      {
         var _loc2_:UnionShopRewardLookWin = new UnionShopRewardLookWin();
         PopUpCenter.addPopUp(UnionShopRewardLookWin.NAME,_loc2_,true,true,this.index);
      }
      
      public function setData(param1:Object) : void
      {
         var xml:XML;
         var startTime:Array = null;
         var stopTime:Array = null;
         var data:Object = param1;
         this.index = data.activityId;
         this.freeTimes = data.freeTime;
         this.goldTimes = data.goldTime;
         this.jifenWan = data.pointNum;
         this.myGains.text = this.jifenWan.toString();
         if(data.gameType == 1)
         {
            this.gameOne.visible = true;
            this.gameTwo.visible = false;
            this.gameOne.getData(data.gameInfo,this.index);
         }
         else
         {
            this.gameOne.visible = false;
            this.gameTwo.visible = true;
            this.gameTwo.setData(data.gameInfo,this.index);
         }
         xml = XmlManager.getXml("guaguale").elements().(@id == index)[0];
         this.guaText.htmlText = decodeURIComponent(String(xml.@help).replace(/\\n/g,"\n")) + "\n" + StringUtil.substitute(Globalization.getString("sweepStakes.16"),xml.@last_id,this.freeTimes) + "\n" + StringUtil.substitute(Globalization.getString("sweepStakes.17"),int(xml.@last_id) + 1,this.goldTimes);
         this.another.setToolTip(StringUtil.substitute(Globalization.getString("sweepStakes.15"),xml.@card_cost));
         startTime = [];
         stopTime = [];
         startTime = ModelUtilities.timeStringToArray(xml.@opentime);
         stopTime = ModelUtilities.timeStringToArray(xml.@endtime);
         this.huodong.htmlText = StringUtil.substitute(Globalization.getString("sweepStakes.19"),startTime[0],startTime[1],startTime[2],startTime[3],startTime[4],startTime[5],stopTime[0],stopTime[1],stopTime[2],stopTime[3],stopTime[4],stopTime[5]);
      }
      
      public function updateData(param1:Object, param2:String, param3:String) : void
      {
         if(param1.gameType == 1)
         {
            this.gameOne.visible = true;
            this.gameTwo.visible = false;
            this.gameOne.getData(param1.gameInfo,this.index,param2,param3);
         }
         else
         {
            this.gameOne.visible = false;
            this.gameTwo.visible = true;
            this.gameTwo.setData(param1.gameInfo,this.index,param2,param3);
         }
      }
      
      public function updateTimesData(param1:Object) : void
      {
         var itemComp:GetItemWindow;
         var xml:XML;
         var data:Object = param1;
         this.freeTimes = data.freeTime;
         this.goldTimes = data.goldTime;
         this.jifenWan = data.pointNum;
         this.myGains.text = this.jifenWan.toString();
         PopUpCenter.removePopUp(GetItemWindow.NAME);
         if(data.items.length == 0)
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("sweepStakes.23"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return;
         }
         itemComp = new GetItemWindow(data.items);
         PopUpCenter.addPopUp(GetItemWindow.NAME,itemComp,true,true);
         xml = XmlManager.getXml("guaguale").elements().(@id == index)[0];
         this.guaText.htmlText = decodeURIComponent(String(xml.@help).replace(/\\n/g,"\n")) + "\n" + StringUtil.substitute(Globalization.getString("sweepStakes.16"),xml.@last_id,this.freeTimes) + "\n" + StringUtil.substitute(Globalization.getString("sweepStakes.17"),int(xml.@last_id) + 1,this.goldTimes);
      }
      
      override public function dispose() : void
      {
         super.dispose();
         AppFacade.instance.removeMediator(SweepstakeMediator.NAME);
      }
   }
}

