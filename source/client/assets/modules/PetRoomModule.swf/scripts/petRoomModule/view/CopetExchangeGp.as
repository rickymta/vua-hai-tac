package petRoomModule.view
{
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import game.data.MainData;
   import game.data.group.HeroData;
   import game.events.PageNavigatorEvent;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import game.xmlParsers.onLineReward.OnLineRewardManager;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.container.UIBox;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.page.BigPageNavigator;
   import mmo.ui.control.slot.PrizeSlot;
   import mx.utils.StringUtil;
   import petRoomModule.event.MyEvent;
   import util.Globalization;
   
   public class CopetExchangeGp extends UISprite
   {
      
      public static const EVENT_GET_AWARD:String = "EVENT_GET_AWARD";
      
      private var box:UIBox;
      
      private var _horPage:BigPageNavigator;
      
      private var _day:int;
      
      private var _cardID:int;
      
      private var _titleBg:UISkin;
      
      public var _exchangeBtn:Button;
      
      private var _cardName:String;
      
      public var maxNum:int;
      
      public var EXCHANGE_MAX_NUM:int = 2;
      
      public var itemNum:int;
      
      public var mc:MovieClip;
      
      public var petHomeLb:Label;
      
      private var infoBg:UISkin;
      
      private var infoTitLb:Label;
      
      private var _petNum:Number;
      
      private var _petName:String;
      
      public var awardTxt:Label;
      
      private var hasGetAwardOb:Object;
      
      private var txtBg:UISkin;
      
      public function CopetExchangeGp()
      {
         super();
         this.infoBg = UIManager.getUISkin("pane_bg");
         this.infoBg.width = 145;
         this.infoBg.height = 185;
         this.infoBg.x = 5;
         this.infoBg.y = 5;
         addChild(this.infoBg);
         this.infoTitLb = new Label(Globalization.getString("petRoom.12"),TextFormatLib.format_0xebce82_12px,null,true);
         this.infoTitLb.x = this.infoBg.x;
         this.infoTitLb.y = this.infoBg.y + 2;
         this.infoTitLb.autoSize = "center";
         this.infoTitLb.width = 145;
         addChild(this.infoTitLb);
         this.petHomeLb = new Label("",TextFormatLib.format_0xebce82_12px);
         this.petHomeLb.x = 15;
         this.petHomeLb.y = 30;
         this.petHomeLb.width = 130;
         this.petHomeLb.wordWrap = true;
         this.petHomeLb.multiline = true;
         addChild(this.petHomeLb);
         this.txtBg = UIManager.getUISkin("text_bg");
         this.txtBg.setSize(153,55);
         this.txtBg.x = 2;
         this.txtBg.y = this.infoTitLb.y + 190;
         addChild(this.txtBg);
         this.awardTxt = new Label(Globalization.getString("petRoom.13"),TextFormatLib.format_0xebce82_12px);
         this.awardTxt.width = 150;
         this.awardTxt.multiline = true;
         this.awardTxt.wordWrap = true;
         this.awardTxt.x = 8;
         this.awardTxt.y = this.txtBg.y + 10;
         addChild(this.awardTxt);
         this.infoBg = UIManager.getUISkin("pane_bg");
         this.infoBg.width = 145;
         this.infoBg.height = 185;
         this.infoBg.x = 5;
         this.infoBg.y = 260;
         addChild(this.infoBg);
         this.infoTitLb = new Label(Globalization.getString("petRoom.14"),TextFormatLib.format_0xebce82_12px,null,true);
         this.infoTitLb.x = this.infoBg.x;
         this.infoTitLb.y = this.infoBg.y + 2;
         this.infoTitLb.autoSize = "center";
         this.infoTitLb.width = 145;
         addChild(this.infoTitLb);
         this.box = new UIBox();
         this.box.leftSpace = 0;
         this.box.topSpace = 4;
         this.box.lineMaxChildrenNumber = 6;
         this.box.rowMaxChildrenNumber = 1;
         this.box.rowSpace = 8;
         this.box.x = 25;
         this.box.y = 310;
         addChild(this.box);
         this._exchangeBtn = new Button(Globalization.getString("mail.11"),TextFormatLib.format_verdana_0xffed89_12px,85,UIManager.getMultiUISkin("button_big"));
         addChild(this._exchangeBtn);
         this._exchangeBtn.x = 35;
         this._exchangeBtn.y = this.box.y + this.box.height + 90;
         this._exchangeBtn.addEventListener(MouseEvent.CLICK,this.exchangeHandler);
      }
      
      private function exchangeHandler(param1:MouseEvent) : void
      {
         var _loc2_:MyEvent = new MyEvent(EVENT_GET_AWARD);
         var _loc3_:Object = new Object();
         _loc3_.id = this._cardID;
         _loc3_.name = this._petName;
         _loc3_.maxNum = this.maxNum;
         _loc3_.itemNum = this.itemNum;
         _loc2_.obj = _loc3_;
         dispatchEvent(_loc2_);
      }
      
      public function setData(param1:int, param2:int, param3:String, param4:Object, param5:Boolean = false) : void
      {
         var _loc16_:int = 0;
         var _loc17_:int = 0;
         var _loc22_:int = 0;
         var _loc23_:int = 0;
         var _loc24_:int = 0;
         var _loc25_:String = null;
         var _loc26_:int = 0;
         var _loc27_:int = 0;
         var _loc28_:int = 0;
         var _loc29_:int = 0;
         var _loc30_:PrizeSlot = null;
         this._cardID = param1;
         this._petNum = param2;
         this._petName = param3;
         this.hasGetAwardOb = param4;
         var _loc6_:String = "typeNum_" + param1;
         var _loc7_:String = XmlManager.copetRoomXml.petattached_illustrations.attribute(_loc6_);
         var _loc8_:Array = _loc7_.split("|");
         var _loc9_:String = "typeName_" + param1;
         var _loc10_:String = XmlManager.copetRoomXml.petattached_illustrations.attribute(_loc9_);
         var _loc11_:Array = _loc10_.split("|");
         this.petHomeLb.text = _loc11_[1];
         var _loc12_:String = "typeReward_" + param1;
         var _loc13_:String = XmlManager.copetRoomXml.petattached_illustrations.attribute(_loc12_);
         var _loc14_:Array = _loc13_.split("|");
         var _loc15_:String = Globalization.getString("copetRoom.6");
         if(param2 < int(_loc8_[0]))
         {
            this.awardTxt.htmlText = StringUtil.substitute(_loc15_,this._petName,int(_loc8_[0]));
            _loc17_ = int(_loc14_[0]);
            this.btnCheck(false);
         }
         else if(param2 == int(_loc8_[0]))
         {
            this.awardTxt.htmlText = StringUtil.substitute(_loc15_,this._petName,this._petNum);
            this.btnCheck(true);
            _loc17_ = int(_loc14_[0]);
         }
         else if(param2 >= int(_loc8_[_loc8_.length - 1]))
         {
            this.awardTxt.htmlText = StringUtil.substitute(_loc15_,this._petName,int(_loc8_[_loc8_.length - 1]));
            _loc17_ = int(_loc14_[_loc14_.length - 1]);
            this.btnCheck(true);
         }
         else
         {
            _loc22_ = 1;
            while(_loc22_ < _loc8_.length)
            {
               _loc24_ = _loc22_ - 1;
               if(param2 < int(_loc8_[_loc22_]) && param2 > int(_loc8_[_loc24_]))
               {
                  _loc16_ = _loc24_;
                  break;
               }
               if(param2 == int(_loc8_[_loc22_]))
               {
                  _loc16_ = _loc22_;
                  break;
               }
               _loc22_++;
            }
            this.awardTxt.htmlText = StringUtil.substitute(_loc15_,this._petName,int(_loc8_[_loc16_]));
            _loc17_ = int(_loc14_[_loc16_]);
            this.btnCheck(true);
         }
         if(param4[param1])
         {
            _loc25_ = String(param4[param1]);
            _loc26_ = _loc8_.indexOf(_loc25_);
            if(_loc8_[_loc26_ + 1])
            {
               _loc27_ = int(_loc8_[_loc26_ + 1]);
               _loc17_ = int(_loc14_[_loc26_ + 1]);
               if(param2 >= _loc27_)
               {
                  this.btnCheck(true);
               }
               else
               {
                  this.btnCheck(false,Globalization.getString("openprize.9"));
               }
               this.awardTxt.htmlText = StringUtil.substitute(_loc15_,this._petName,_loc27_);
            }
            else
            {
               _loc17_ = int(_loc14_[_loc26_]);
               this.btnCheck(false,Globalization.getString("openprize.9"));
               this.awardTxt.htmlText = StringUtil.substitute(_loc15_,this._petName,_loc8_[_loc26_]);
            }
         }
         else
         {
            _loc17_ = int(_loc14_[0]);
         }
         this.itemNum = OnLineRewardManager.getRewardItemNum(_loc17_);
         var _loc18_:int = int(XmlManager.giftPrize[_loc17_].attribute("max_prize"));
         this.maxNum = _loc18_;
         var _loc19_:int = int(HeroData(MainData.getInstance().groupData.roleModle).level);
         var _loc20_:int = 10;
         this.box.clearAllChild(this.box);
         var _loc21_:int = 0;
         if(_loc18_ > this.EXCHANGE_MAX_NUM)
         {
            if(!this._horPage)
            {
               this._horPage = new BigPageNavigator(115,35,UIManager.getMultiUISkin("littlePrizeLeftArrow"),UIManager.getMultiUISkin("littlePrizeRightArrow"));
               this._horPage.x = 10;
               this._horPage.y = 320;
               this.addChild(this._horPage);
               this._horPage.addEventListener(PageNavigatorEvent.PAGE_CHANGE,this.onPageChange);
            }
            this._horPage.totalPage = Math.ceil(_loc18_ / this.EXCHANGE_MAX_NUM);
            if(this._horPage)
            {
               this._horPage.visible = true;
            }
            if(param5)
            {
               this._horPage.currentPage = 1;
            }
            _loc28_ = int(this._horPage.currentPage);
            _loc29_ = int(this._horPage.totalPage);
            _loc21_ = (_loc28_ - 1) * this.EXCHANGE_MAX_NUM;
            _loc18_ = _loc28_ == _loc29_ ? _loc18_ : int(_loc28_ * this.EXCHANGE_MAX_NUM);
         }
         else if(this._horPage)
         {
            this._horPage.visible = false;
         }
         while(_loc21_ < _loc18_)
         {
            _loc30_ = new PrizeSlot();
            _loc30_.setData(_loc17_,_loc21_ + 1,_loc19_);
            this.box.addChild(_loc30_);
            _loc21_++;
         }
         param5 = false;
      }
      
      private function btnCheck(param1:Boolean, param2:String = "") : void
      {
         this._exchangeBtn.mouseChildren = param1;
         this._exchangeBtn.mouseEnabled = param1;
         if(param1)
         {
            this._exchangeBtn.filters = [];
            this._exchangeBtn.text = Globalization.getString("mail.11");
         }
         else
         {
            this._exchangeBtn.filters = [FilterLib.enbaleFilter];
            if(param2 == "")
            {
               this._exchangeBtn.text = Globalization.getString("mail.11");
            }
            else
            {
               this._exchangeBtn.text = Globalization.getString("openprize.9");
            }
         }
      }
      
      private function onPageChange(param1:PageNavigatorEvent) : void
      {
         this.setData(this._cardID,this._petNum,this._petName,this.hasGetAwardOb);
      }
      
      override public function get height() : Number
      {
         return 48;
      }
   }
}

