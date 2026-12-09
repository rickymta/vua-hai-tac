package game.modules.prize.view
{
   import flash.display.Bitmap;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import game.Environment;
   import game.events.PageNavigatorEvent;
   import game.manager.UIManager;
   import game.manager.UrlManager;
   import game.modules.prize.mediators.OpenPrizeMediator;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.Core;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.page.PageNavigator;
   import mmo.ui.control.slot.Slot;
   import mmo.ui.control.slot.SlotTemplete;
   import mmo.ui.control.tab.TabButton;
   import mmo.ui.control.window.PopUpWindow;
   import util.Globalization;
   
   public class OpenPrizeWindow extends PopUpWindow
   {
      
      public static const NAME:String = "PrizeWindow";
      
      private var btnList:Array;
      
      private var prizeList:Array;
      
      private var bitmap:Bitmap;
      
      private var descriptionlabel:Label;
      
      private var context:Label;
      
      private var requireTF:Label;
      
      private var prizeTF:Label;
      
      private var prizeSlot:Slot;
      
      private var prizeSlotTF:Label;
      
      private var numSprite:Sprite;
      
      private var receive:Button;
      
      private var pageNavigator:PageNavigator;
      
      private var selectbtn:TabButton;
      
      private var imgUrl:String;
      
      public function OpenPrizeWindow()
      {
         var _loc17_:Label = null;
         var _loc23_:TabButton = null;
         super(655,480);
         this.isLive = true;
         this.allowDrag = true;
         this.setTitleImageData(UIManager.getUISkin("title_openprize").bitmapData,-12);
         var _loc1_:UISkin = UIManager.getUISkin("group_bg");
         _loc1_.x = 7;
         _loc1_.y = 0;
         _loc1_.width = 150;
         _loc1_.height = 425;
         pane.addChild(_loc1_);
         var _loc2_:UISkin = UIManager.getUISkin("group_bg");
         _loc2_.x = 160;
         _loc2_.y = 60;
         _loc2_.width = 480;
         _loc2_.height = 340;
         pane.addChild(_loc2_);
         var _loc3_:UISkin = UIManager.getUISkin("pane_bg_light");
         _loc3_.x = 170;
         _loc3_.y = 70;
         _loc3_.width = 458;
         _loc3_.height = 170;
         pane.addChild(_loc3_);
         this.descriptionlabel = new Label("",TextFormatLib.format_0xFFFFFF_12px,[FilterLib.glow_0x272727],false);
         this.descriptionlabel.width = 425;
         this.descriptionlabel.height = 100;
         this.descriptionlabel.x = 185;
         this.descriptionlabel.y = 85;
         this.descriptionlabel.wordWrap = true;
         pane.addChild(this.descriptionlabel);
         var _loc4_:UISkin = UIManager.getUISkin("split_line");
         _loc4_.width = 425;
         _loc4_.x = 180;
         _loc4_.y = 185;
         pane.addChild(_loc4_);
         var _loc5_:Label = new Label(Globalization.getString("openprize.3"),TextFormatLib.format_0x00FF00_12px,[FilterLib.glow_0x272727]);
         _loc5_.x = 190;
         _loc5_.y = 190;
         pane.addChild(_loc5_);
         this.context = new Label("",TextFormatLib.format_0x00FF00_12px,[FilterLib.glow_0x272727]);
         this.context.x = 260;
         this.context.y = 190;
         pane.addChild(this.context);
         var _loc6_:Label = new Label(Globalization.getString("openprize.4"),TextFormatLib.format_0x00FF00_12px,[FilterLib.glow_0x272727]);
         _loc6_.x = 190;
         _loc6_.y = 210;
         pane.addChild(_loc6_);
         if(Environment.loadingParams.openDateTime == null || Environment.loadingParams.openDateTime == "")
         {
            return;
         }
         var _loc7_:Array = Environment.loadingParams.openDateTime.toString().split("-");
         var _loc8_:int = int(_loc7_[0]);
         var _loc9_:int = int(_loc7_[1] - 1);
         var _loc10_:int = int(_loc7_[2]);
         var _loc11_:int = int(_loc7_[3]);
         var _loc12_:int = int(_loc7_[4]);
         var _loc13_:int = int(_loc7_[5]);
         var _loc14_:Date = new Date(_loc8_,_loc9_,_loc10_,_loc11_,_loc12_,_loc13_);
         var _loc15_:Date = new Date();
         _loc15_ = _loc14_;
         var _loc16_:String = _loc14_.fullYear + Globalization.getString("openprize.5") + (_loc14_.month + 1) + Globalization.getString("openprize.6") + _loc14_.date + Globalization.getString("openprize.7") + " " + this.formatTime(_loc14_.hours) + ":" + this.formatTime(_loc14_.minutes) + ":" + this.formatTime(_loc14_.seconds);
         _loc15_.hours += 72;
         _loc16_ += "--" + _loc15_.fullYear + Globalization.getString("openprize.5") + (_loc15_.month + 1) + Globalization.getString("openprize.6") + _loc15_.date + Globalization.getString("openprize.7") + " " + this.formatTime(_loc15_.hours) + ":" + this.formatTime(_loc15_.minutes) + ":" + this.formatTime(_loc15_.seconds);
         _loc17_ = new Label(_loc16_,TextFormatLib.format_0x00FF00_12px,[FilterLib.glow_0x272727]);
         _loc17_.x = 260;
         _loc17_.y = 210;
         pane.addChild(_loc17_);
         this.pageNavigator = new PageNavigator();
         this.pageNavigator.x = 32;
         this.pageNavigator.y = 390;
         pane.addChild(this.pageNavigator);
         this.pageNavigator.addEventListener(PageNavigatorEvent.PAGE_CHANGE,this.onPageChangeHandler);
         var _loc18_:UISkin = UIManager.getUISkin("prize_bg_2");
         _loc18_.x = 155;
         _loc18_.y = 14;
         pane.addChild(_loc18_);
         var _loc19_:UISkin = UIManager.getUISkin("prize_bg_3");
         _loc19_.x = 173;
         _loc19_.y = 248;
         pane.addChild(_loc19_);
         this.receive = new Button(Globalization.getString("openprize.8"),null,70,UIManager.getMultiUISkin("button_big"));
         this.receive.x = 365;
         this.receive.y = 405;
         this.receive.addEventListener(MouseEvent.CLICK,this.onMouseClickHandler);
         pane.addChild(this.receive);
         this.requireTF = new Label("",TextFormatLib.format_0xFFFFFF_12px,[FilterLib.glow_0x272727],false);
         this.requireTF.x = 188;
         this.requireTF.y = 296;
         this.requireTF.width = 130;
         this.requireTF.height = 70;
         this.requireTF.wordWrap = true;
         pane.addChild(this.requireTF);
         this.prizeTF = new Label("",TextFormatLib.format_0xFFFFFF_12px_center,[FilterLib.glow_0x272727],false);
         this.prizeTF.x = 338;
         this.prizeTF.y = 285;
         this.prizeTF.width = 130;
         this.prizeTF.height = 70;
         this.prizeTF.wordWrap = true;
         pane.addChild(this.prizeTF);
         this.prizeSlot = new Slot();
         this.prizeSlot.x = 375;
         this.prizeSlot.y = 331;
         pane.addChild(this.prizeSlot);
         this.prizeSlotTF = new Label("",TextFormatLib.format_0xFFFFFF_12px,[FilterLib.glow_0x272727],false);
         this.prizeSlotTF.x = 425;
         this.prizeSlotTF.y = 360;
         pane.addChild(this.prizeSlotTF);
         this.numSprite = new Sprite();
         this.numSprite.x = 500;
         this.numSprite.y = 315;
         pane.addChild(this.numSprite);
         this.prizeList = PrizeActivityManager.getInstance().prizeList;
         var _loc20_:int = 13;
         var _loc21_:int = 10;
         this.btnList = [];
         var _loc22_:int = 0;
         while(_loc22_ < 9)
         {
            _loc23_ = new TabButton("",UIManager.getMultiUISkin("button_prize"));
            _loc23_.checkTextFormat = TextFormatLib.format_0xFFFFFF_14px;
            _loc23_.normalTextFormat = TextFormatLib.format_0xffed89_14px;
            _loc23_.x = _loc20_;
            _loc23_.y = _loc21_;
            _loc23_.offsetY = 10;
            pane.addChild(_loc23_);
            _loc23_.addEventListener(MouseEvent.CLICK,this.selectActivityHandler);
            _loc21_ += 42;
            this.btnList.push(_loc23_);
            _loc22_ += 1;
         }
         AppFacade.instance.registerMediator(new OpenPrizeMediator(this));
         this.showHander = this.onShowHandler;
         this.closeHander = this.onCloseHandler;
      }
      
      private function formatTime(param1:int) : String
      {
         if(param1 < 10)
         {
            return "0" + param1;
         }
         return "" + param1;
      }
      
      private function selectActivityHandler(param1:MouseEvent) : void
      {
         var _loc7_:UISkin = null;
         var _loc8_:SlotTemplete = null;
         var _loc9_:int = 0;
         var _loc10_:int = 0;
         var _loc11_:String = null;
         if(this.selectbtn != null)
         {
            this.selectbtn.isCheck = false;
         }
         this.selectbtn = param1.currentTarget as TabButton;
         this.selectbtn.isCheck = true;
         var _loc2_:Prize = this.prizeList[this.btnList.indexOf(param1.currentTarget)] as Prize;
         this.imgUrl = UrlManager.getOpenPrizeImg(_loc2_.imgID);
         Core.dataLib.load([this.imgUrl],this.onLoadComplete);
         this.descriptionlabel.htmlText = _loc2_.description;
         this.context.text = _loc2_.content;
         this.requireTF.htmlText = _loc2_.require;
         var _loc3_:String = "";
         if(_loc2_.belly != 0)
         {
            _loc3_ += "<font color=\'#ffffff\'>" + _loc2_.belly + Globalization.beili + "</font>\n";
         }
         else if(_loc2_.execution != 0)
         {
            _loc3_ += "<font color=\'#ffb932\'>" + _loc2_.execution + Globalization.xingdongli + "</font>\n";
         }
         else if(_loc2_.experience != 0)
         {
            _loc3_ += "<font color=\'#ffffff\'>" + _loc2_.experience + Globalization.yueli + "</font>\n";
         }
         else if(_loc2_.gold != 0)
         {
            _loc3_ += "<font color=\'#fff600\'>" + _loc2_.gold + Globalization.jinbi + "</font>\n";
         }
         else if(_loc2_.prestige != 0)
         {
            _loc3_ += "<font color=\'#00ff00\'>" + _loc2_.prestige + Globalization.shengwang + "</font>\n";
         }
         if(_loc2_.items == "")
         {
            this.prizeSlot.visible = false;
            this.prizeSlotTF.visible = false;
            this.prizeTF.y = 300;
         }
         else
         {
            _loc8_ = new SlotTemplete();
            _loc8_.tempID = int(_loc2_.items);
            this.prizeSlot.visible = true;
            this.prizeSlotTF.visible = true;
            this.prizeSlotTF.text = "x" + _loc2_.itemnums;
            this.prizeTF.y = 290;
            this.prizeSlot.setItem(_loc8_,false,false,false,false);
         }
         this.prizeTF.htmlText = _loc3_;
         if(_loc2_.canReceive == 0)
         {
            this.receive.enabled = false;
            this.receive.text = Globalization.getString("openprize.8");
         }
         else if(_loc2_.canReceive == 1)
         {
            this.receive.enabled = true;
            this.receive.text = Globalization.getString("openprize.8");
         }
         else if(_loc2_.canReceive == 2)
         {
            this.receive.enabled = false;
            this.receive.text = Globalization.getString("openprize.9");
         }
         while(this.numSprite.numChildren > 0)
         {
            this.numSprite.removeChildAt(0);
         }
         var _loc4_:String = "";
         var _loc5_:int = 0;
         var _loc6_:int = 20;
         if(_loc2_.maxGift == 0)
         {
            _loc7_ = UIManager.getUISkin("wuxianzhi");
            _loc7_.x = 15;
            this.numSprite.addChild(_loc7_);
         }
         else
         {
            _loc4_ = _loc2_.maxGift - _loc2_.currentGift + "/" + _loc2_.maxGift;
            _loc9_ = _loc4_.length;
            if(_loc9_ < 5)
            {
               _loc5_ = 20;
            }
            else
            {
               _loc5_ = 3;
            }
            _loc10_ = 0;
            while(_loc10_ < _loc9_)
            {
               _loc11_ = _loc4_.substring(_loc10_,_loc10_ + 1);
               if(_loc11_ == "/")
               {
                  _loc7_ = UIManager.getUISkin("xg");
               }
               else
               {
                  _loc7_ = UIManager.getUISkin("n" + _loc11_);
               }
               _loc7_.x = _loc5_ + _loc6_ * _loc10_;
               this.numSprite.addChild(_loc7_);
               _loc10_ += 1;
            }
         }
      }
      
      private function onLoadComplete() : void
      {
         if(this.bitmap != null)
         {
            pane.removeChild(this.bitmap);
            this.bitmap = null;
         }
         this.bitmap = Core.dataLib.getImg(this.imgUrl);
         pane.addChild(this.bitmap);
         this.bitmap.x = (490 - this.bitmap.width) / 2 + 158;
         this.bitmap.y = 10;
      }
      
      public function onShowHandler(param1:Object = null) : void
      {
         AppFacade.instance.sendNotification(NoticeConst.GET_PRIZE_STATUS);
      }
      
      public function onCloseHandler() : void
      {
      }
      
      private function onPageChangeHandler(param1:PageNavigatorEvent) : void
      {
      }
      
      private function onMouseClickHandler(param1:MouseEvent) : void
      {
         var _loc2_:Prize = this.prizeList[this.btnList.indexOf(this.selectbtn)] as Prize;
         AppFacade.instance.sendNotification(NoticeConst.FETCH_PRIZE,_loc2_);
      }
      
      public function setPrizeCount(param1:Object) : void
      {
         var _loc2_:int = int(this.prizeList.length);
         var _loc3_:int = 0;
         while(_loc3_ < _loc2_)
         {
            (this.prizeList[_loc3_] as Prize).canReceive = param1[(this.prizeList[_loc3_] as Prize).id].get;
            (this.prizeList[_loc3_] as Prize).currentGift = param1[(this.prizeList[_loc3_] as Prize).id].num;
            _loc3_ += 1;
         }
         this.init();
      }
      
      private function init() : void
      {
         var _loc1_:int = int(this.prizeList.length);
         var _loc2_:int = 0;
         while(_loc2_ < _loc1_)
         {
            if(this.prizeList[_loc2_] != null && this.prizeList[_loc2_] != undefined)
            {
               this.btnList[_loc2_].text = (this.prizeList[_loc2_] as Prize).name;
               this.btnList[_loc2_].visible = true;
            }
            else
            {
               this.btnList[_loc2_].visible = false;
            }
            _loc2_ += 1;
         }
         if(this.selectbtn != null)
         {
            this.selectbtn.dispatchEvent(new MouseEvent(MouseEvent.CLICK));
         }
         else
         {
            this.btnList[0].dispatchEvent(new MouseEvent(MouseEvent.CLICK));
         }
      }
   }
}

