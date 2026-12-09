package allBlue.view.levelUp
{
   import allBlue.dataManager.AllBlueManager;
   import allBlue.proxy.AllblueLevelUpProxy;
   import allBlue.view.component.FishMove;
   import allBlue.view.component.FishingGuessItem;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import game.data.MainData;
   import game.data.closeNoticeData.CloseNoticeFuncNode;
   import game.manager.AssetManager;
   import game.manager.UIManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.ImgButton;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.window.ConfirmSwitchShowWindow;
   import mmo.ui.control.window.PopUpWindow;
   import mx.utils.StringUtil;
   import util.DisplayHelper;
   import util.Globalization;
   
   public class FishingGameWin extends PopUpWindow
   {
      
      public static const NAME:String = "allBlue.view.levelUp.FishingGameWin";
      
      private var _numLabel:Label;
      
      private var _fishingSp:Sprite;
      
      private var _fishingArr:Array = [];
      
      private var _fishEffectArr:Array = [];
      
      private var _btnSp:Sprite;
      
      private var _selType:int;
      
      public function FishingGameWin()
      {
         super(530,548);
         this.isLive = true;
         setTitleImageData(UIManager.getUISkin("allblueFingerGame").bitmapData,-30);
         this.initUI();
      }
      
      private function initUI() : void
      {
         var _loc11_:int = 0;
         var _loc12_:String = null;
         var _loc13_:FishingGuessItem = null;
         var _loc1_:UISkin = UIManager.getUISkin("pane_bg_light");
         _loc1_.x = 2;
         _loc1_.setSize(512,100);
         pane.addChild(_loc1_);
         var _loc2_:Label = new Label(Globalization.getString("AllBlue.43"),TextFormatLib.format_0xffdb14_14px);
         _loc2_.x = 16;
         _loc2_.y = 12;
         pane.addChild(_loc2_);
         this._numLabel = new Label("",TextFormatLib.format_0xffdb14_14px);
         this._numLabel.x = 140;
         this._numLabel.y = 12;
         pane.addChild(this._numLabel);
         var _loc3_:Label = new Label("",TextFormatLib.format_0xffdb14_14px);
         _loc3_.x = 16;
         _loc3_.y = 39;
         _loc3_.width = 512;
         _loc3_.wordWrap = true;
         _loc3_.htmlText = StringUtil.substitute(Globalization.getString("AllBlue.44"),AllBlueManager.instance.getGoldWinner());
         pane.addChild(_loc3_);
         var _loc4_:Label = new Label(Globalization.getString("AllBlue.80"),TextFormatLib.format_0x00FF00_12px);
         _loc4_.x = 16;
         _loc4_.y = 64;
         pane.addChild(_loc4_);
         this._fishingSp = new Sprite();
         this._fishingSp.x = 2;
         this._fishingSp.y = 108;
         pane.addChild(this._fishingSp);
         var _loc5_:UISkin = UIManager.getUISkin("allblueFingerGameBg");
         _loc5_.x = 4;
         this._fishingSp.addChild(_loc5_);
         var _loc6_:UISkin = UIManager.getUISkin("allblueFingerGameDesc");
         _loc6_.x = 170;
         _loc6_.y = 15;
         this._fishingSp.addChild(_loc6_);
         this._btnSp = new Sprite();
         this._btnSp.x = 10;
         this._btnSp.y = 370;
         pane.addChild(this._btnSp);
         var _loc7_:UISkin = UIManager.getUISkin("pane_bg_light");
         _loc7_.setSize(490,106);
         this._btnSp.addChild(_loc7_);
         var _loc8_:Array = AllBlueManager.instance.getFishingGamePoint();
         var _loc9_:Number = AllBlueManager.instance.getFishingMultiple();
         var _loc10_:int = 0;
         while(_loc10_ < 3)
         {
            _loc11_ = AllBlueManager.instance.getFishingGameNeedBelly(_loc10_ + 1);
            _loc12_ = "";
            if(_loc10_ == 0)
            {
               _loc12_ = StringUtil.substitute(Globalization.getString("AllBlue.84"),_loc11_,_loc8_[1]);
            }
            else if(_loc10_ == 1)
            {
               _loc12_ = StringUtil.substitute(Globalization.getString("AllBlue.85"),_loc11_,_loc8_[2],_loc8_[0]);
            }
            else
            {
               _loc11_ = AllBlueManager.instance.getGoldWinner();
               _loc12_ = StringUtil.substitute(Globalization.getString("AllBlue.86"),_loc11_,int(_loc8_[2]) * _loc9_);
            }
            _loc13_ = new FishingGuessItem(_loc10_ + 1,_loc12_);
            _loc13_.x = 40 + _loc10_ * 153;
            _loc13_.y = 10;
            this._btnSp.addChild(_loc13_);
            _loc13_.addEventListener(MouseEvent.CLICK,this.fingerGuessHandler);
            _loc10_++;
         }
      }
      
      private function addFish() : void
      {
         var _loc4_:Array = null;
         var _loc5_:String = null;
         var _loc6_:int = 0;
         var _loc1_:Array = AllBlueManager.instance.getAppFishIds();
         var _loc2_:Array = [0,5,7];
         var _loc3_:int = 0;
         while(_loc3_ < 3)
         {
            _loc4_ = _loc1_[_loc2_[_loc3_]].split("|");
            _loc5_ = "";
            _loc6_ = 0;
            if(_loc3_ == 0)
            {
               _loc5_ = "GroupFish200001";
               _loc6_ = 1;
            }
            else if(_loc3_ == 1)
            {
               _loc5_ = _loc4_[2];
               _loc6_ = 3;
            }
            else if(_loc3_ == 2)
            {
               _loc5_ = _loc4_[2];
               _loc6_ = 2;
            }
            this.createFish(_loc5_,_loc6_);
            _loc3_++;
         }
      }
      
      private function createFish(param1:String, param2:int) : void
      {
         var _loc4_:MovieClip = null;
         var _loc5_:FishMove = null;
         var _loc3_:int = 0;
         while(_loc3_ < param2)
         {
            _loc4_ = AssetManager.getMc(param1);
            _loc5_ = new FishMove(_loc4_,100,64,320,200,false);
            _loc5_.add();
            _loc5_.move();
            _loc5_.lastX = 120 + Math.random() * 260;
            _loc5_.lastY = 64 + Math.random() * 200;
            this._fishingSp.addChild(_loc5_);
            this._fishingArr.push(_loc5_);
            _loc3_++;
         }
      }
      
      private function fingerGuessHandler(param1:MouseEvent) : void
      {
         var clickCheckHandler:Function;
         var sel:FishingGuessItem = null;
         var needBelly:int = 0;
         var myBelly:Number = NaN;
         var myGold:Number = 0;
         var needGold:int = 0;
         var win:ConfirmSwitchShowWindow = null;
         var event:MouseEvent = param1;
         var proxy:AllblueLevelUpProxy = AppFacade.instance.retrieveProxy(AllblueLevelUpProxy.NAME) as AllblueLevelUpProxy;
         if(AllBlueManager.instance.isMaxLevel(proxy.curLevel))
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("AllBlue.53"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return;
         }
         if(proxy.surplusFishingNum <= 0)
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("AllBlue.45"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return;
         }
         if(event.target is ImgButton)
         {
            sel = event.target.parent as FishingGuessItem;
         }
         else
         {
            sel = event.target as FishingGuessItem;
         }
         this._selType = sel.id;
         if(this._selType != 3)
         {
            needBelly = AllBlueManager.instance.getFishingGameNeedBelly(this._selType);
            myBelly = Number(MainData.getInstance().userData.belly_num);
            if(myBelly < needBelly)
            {
               AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("explore.68"),
                  "textFormat":TextFormatLib.format_0xFF0000_14px
               });
               return;
            }
            AppFacade.instance.sendNotification(NoticeConst.CS_ALLBLUE_FISHING_GAME,this._selType);
         }
         else
         {
            myGold = Number(MainData.getInstance().userData.gold_num);
            needGold = AllBlueManager.instance.getGoldWinner();
            if(myGold < needGold)
            {
               AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("Gl.51"),
                  "textFormat":TextFormatLib.format_0xFF0000_14px
               });
               return;
            }
            if(MainData.getInstance().closeGoldNoticeData.isCloseGoldNotice(CloseNoticeFuncNode.NODE_ALLBLUE_LEVEL_UP))
            {
               AppFacade.instance.sendNotification(NoticeConst.CS_ALLBLUE_FISHING_GAME,sel.id);
            }
            else
            {
               clickCheckHandler = function(param1:Event = null):void
               {
                  var _loc2_:Array = MainData.getInstance().closeGoldNoticeData.setCloseGoldNotic(CloseNoticeFuncNode.NODE_ALLBLUE_LEVEL_UP,win.cbAlertAgain.isCheck);
                  AppFacade.instance.sendNotification(NoticeConst.CS_SET_COSTNOTICE,_loc2_);
               };
               win = PopUpCenter.getWinByName(this.name + "confirmSwitchShowWindow") as ConfirmSwitchShowWindow;
               win && (win.cbAlertAgain.isCheck = false);
               win = PopUpCenter.confirmSwitchShowWin(this,"FishGame",StringUtil.substitute(Globalization.getString("AllBlue.58"),needGold),function():void
               {
                  AppFacade.instance.sendNotification(NoticeConst.CS_ALLBLUE_FISHING_GAME,sel.id);
               },clickCheckHandler,0,true);
               win.cbAlertAgain.addEventListener(MouseEvent.CLICK,clickCheckHandler);
            }
         }
      }
      
      override public function show(param1:Object) : void
      {
         this._numLabel.text = String(param1);
         this.addFish();
      }
      
      public function updateData(param1:int) : void
      {
         this._numLabel.text = String(param1);
      }
      
      public function playEffect(param1:int, param2:int, param3:int) : void
      {
         var mc:MovieClip = null;
         var fish:FishMove = null;
         var textPoint:Point = null;
         var fishName:String = null;
         var effect:MovieClip = null;
         var mcComplete1:Function = null;
         var effect2:MovieClip = null;
         var mcComplete2:Function = null;
         var selType:int = param1;
         var getPoint:int = param2;
         var result:int = param3;
         mcComplete1 = function(param1:Event):void
         {
            var _loc2_:FishMove = null;
            DisplayHelper.removeFromStage(effect);
            effect2.gotoAndPlay(1);
            pane.addChild(effect2);
            for each(_loc2_ in _fishingArr)
            {
               _loc2_.remove();
            }
         };
         mcComplete2 = function(param1:Event):void
         {
            DisplayHelper.removeFromStage(effect2);
            addFish();
         };
         for each(mc in this._fishEffectArr)
         {
            DisplayHelper.removeFromStage(mc);
            mc.removeEventListener(Event.COMPLETE,mcComplete1);
            mc.removeEventListener(Event.COMPLETE,mcComplete2);
            mc = null;
         }
         this._fishEffectArr = [];
         for each(fish in this._fishingArr)
         {
            fish.remove();
         }
         textPoint = this._fishingSp.localToGlobal(new Point(100,150));
         fishName = "";
         if(selType == 1)
         {
            fishName = Globalization.getString("AllBlue.70");
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":StringUtil.substitute(Globalization.getString("AllBlue.49"),fishName,getPoint),
               "textFormat":TextFormatLib.format_0xFFFFFF_14px,
               "point":textPoint,
               "isSameTarget":true
            });
         }
         else if(selType == 2)
         {
            if(result == 1)
            {
               fishName = Globalization.getString("AllBlue.71");
               AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":StringUtil.substitute(Globalization.getString("AllBlue.49"),fishName,getPoint),
                  "textFormat":TextFormatLib.format_0xFFFFFF_14px,
                  "point":textPoint,
                  "isSameTarget":true
               });
            }
            else
            {
               AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":StringUtil.substitute(Globalization.getString("AllBlue.50"),getPoint),
                  "textFormat":TextFormatLib.format_0xFFFFFF_14px,
                  "point":textPoint,
                  "isSameTarget":true
               });
            }
         }
         else if(selType == 3)
         {
            fishName = Globalization.getString("AllBlue.73");
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":StringUtil.substitute(Globalization.getString("AllBlue.49"),fishName,getPoint),
               "textFormat":TextFormatLib.format_0xFFFFFF_14px,
               "point":textPoint,
               "isSameTarget":true
            });
         }
         effect = AssetManager.getMc("FishingGameMC" + selType);
         effect.x = 600 - effect.width >> 1;
         effect.y = 240;
         pane.addChild(effect);
         this._fishEffectArr.push(effect);
         effect.addEventListener(Event.COMPLETE,mcComplete1);
         effect2 = AssetManager.getMc("CatchFishNoNet");
         effect2.x = 600 - effect2.width >> 1;
         effect2.y = 240;
         effect2.stop();
         this._fishEffectArr.push(effect2);
         effect2.addEventListener(Event.COMPLETE,mcComplete2);
      }
      
      override public function close() : void
      {
         var _loc1_:FishMove = null;
         for each(_loc1_ in this._fishingArr)
         {
            _loc1_.remove();
         }
         super.close();
      }
      
      override public function get posWidth() : Number
      {
         return 530;
      }
      
      override public function get posHeight() : Number
      {
         return 548;
      }
   }
}

