package grow.view
{
   import flash.events.DataEvent;
   import flash.events.MouseEvent;
   import game.data.MainData;
   import game.events.PageNavigatorEvent;
   import game.manager.AssetManager;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import game.mvc.AppFacade;
   import game.xmlParsers.user.VIPManager;
   import grow.mediator.GrowPlaneMediator;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.container.UIBox;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.ImgButton;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.window.PopUpWindow;
   import mx.utils.StringUtil;
   import util.Globalization;
   import util.StringToDate;
   import util.createLabel;
   import util.time.TimeManager;
   
   public class GrowPlaneWin extends PopUpWindow
   {
      
      public var btn_active:ImgButton;
      
      private var box:UIBox;
      
      private var pageNum:int = 10;
      
      private var txt_goldnotice:Label;
      
      public var btn_charge:ImgButton;
      
      private var vipSkin:UISkin;
      
      public var prized:Object;
      
      public var loginDay:int;
      
      private var txt_goldCharge:Label;
      
      private var activedSkin:UISkin;
      
      private var isActived:Boolean;
      
      private var txt_buyTime:Label;
      
      private var txt_buyDay:Label;
      
      public function GrowPlaneWin()
      {
         super(798,475);
         isLive = false;
         setTitleImageData(AssetManager.getImgData("growplane_title"));
         pane.x += 5;
         var _loc1_:UISkin = UIManager.getUISkin("group_bg");
         _loc1_.setSize(776,377);
         pane.addChild(_loc1_);
         _loc1_ = UIManager.getUISkin("train_bg");
         _loc1_.setSize(718,64);
         _loc1_.x = 30;
         _loc1_.y = 16;
         pane.addChild(_loc1_);
         _loc1_ = UIManager.getUISkin("growplane_notice");
         _loc1_.x = 32 + (596 - _loc1_.width) / 2;
         _loc1_.y = 26;
         pane.addChild(_loc1_);
         this.btn_charge = new ImgButton(UIManager.getMultiUISkin("button_recharge"));
         this.btn_charge.x = 628;
         this.btn_charge.y = 25;
         pane.addChild(this.btn_charge);
         this.box = new UIBox();
         this.box.x = 15;
         this.box.y = 97;
         this.box.lineSpace = 10;
         this.box.rowSpace = 7;
         this.box.lineMaxChildrenNumber = 5;
         pane.addChild(this.box);
         this.btn_active = new ImgButton(UIManager.getMultiUISkin("growplane_active"));
         this.btn_active.x = 335;
         this.btn_active.y = 378;
         pane.addChild(this.btn_active);
         this.txt_goldnotice = new Label("",TextFormatLib.format_0xFFB932_14px);
         this.txt_goldnotice.autoSize = "center";
         this.txt_goldnotice.x = 0;
         this.txt_goldnotice.y = 340;
         this.txt_goldnotice.width = 776;
         pane.addChild(this.txt_goldnotice);
         this.txt_buyTime = createLabel("",498,405,null,pane,"left",TextFormatLib.format_0x00FF00_14px);
         this.txt_buyDay = createLabel("",498,385,null,pane,"left",TextFormatLib.format_0x00FF00_14px);
         AppFacade.instance.registerMediator(new GrowPlaneMediator(this));
      }
      
      private function changePageHandler(param1:PageNavigatorEvent) : void
      {
         this.freshPageInfo();
      }
      
      public function freshPageInfo() : void
      {
         var _loc7_:Array = null;
         var _loc8_:GrowSlot = null;
         this.box.clearAllChild(this.box);
         var _loc1_:XML = XmlManager.getXml("growReward").children()[0];
         var _loc2_:Array = String(_loc1_.@levelGetDold).split(",");
         var _loc3_:Array = String(_loc1_.@iconUrl).split(",");
         var _loc4_:int = 10;
         var _loc5_:int = 0;
         var _loc6_:int = int(MainData.getInstance().groupData.roleModle.level);
         while(_loc5_ < _loc4_)
         {
            if(!_loc2_[_loc5_])
            {
               break;
            }
            _loc7_ = _loc2_[_loc5_].split("|");
            _loc8_ = new GrowSlot(_loc3_[_loc5_] ? UIManager.getUISkin("growSlot_" + _loc3_[_loc5_]) : null,_loc7_[0],_loc7_[1],this.isActived && Boolean(this.prized[_loc5_]),this.loginDay,this.isActived);
            _loc8_.name = _loc5_.toString();
            _loc8_.btn_recieve && _loc8_.btn_recieve.addEventListener(MouseEvent.CLICK,this.recieveHandler);
            this.box.addChild(_loc8_);
            _loc5_++;
         }
      }
      
      override public function show(param1:Object) : void
      {
         super.show(param1);
         if(param1 != -1)
         {
            this.prized = param1.prized;
            this.freshBuyTime(param1.days);
         }
         else
         {
            this.txt_buyTime.text = "";
         }
         this.freshActiveState(param1 != -1,this.prized);
         var _loc2_:XML = XmlManager.getXml("growReward").children()[0];
         var _loc3_:Array = String(_loc2_.@levelGetDold).split(",");
      }
      
      public function freshBuyTime(param1:Number) : void
      {
         var _loc2_:Date = TimeManager.setTimezoneOffset(param1 * 1000);
         this.loginDay = Math.floor((TimeManager.getInstance().getTime() - _loc2_.time) / (24 * 3600000));
         var _loc3_:String = int(_loc2_.month + 1).toString();
         var _loc4_:String = _loc2_.date.toString();
         if(_loc3_.length == 1)
         {
            _loc3_ = "0" + _loc3_;
         }
         if(_loc4_.length == 1)
         {
            _loc4_ = "0" + _loc4_;
         }
         this.txt_buyDay.text = StringUtil.substitute(Globalization.getString("growPlane.11"),this.loginDay);
         this.txt_buyTime.text = StringUtil.substitute(Globalization.getString("growPlane.10"),_loc2_.fullYear,_loc3_,_loc4_,StringToDate.parseTimeStr(_loc2_.hours,_loc2_.minutes,_loc2_.seconds));
      }
      
      public function freshActiveState(param1:Boolean, param2:Object = null) : void
      {
         var _loc3_:XML = null;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         this.isActived = param1;
         param2 && (this.prized = param2);
         this.vipSkin && this.vipSkin.parent && pane.removeChild(this.vipSkin);
         this.vipSkin && this.vipSkin.dispose();
         this.vipSkin = null;
         if(param1)
         {
            this.btn_active && this.btn_active.parent && pane.removeChild(this.btn_active);
            this.btn_active.dispose();
            this.btn_active = null;
            this.activedSkin = this.activedSkin || UIManager.getUISkin("growplane_actived");
            this.activedSkin.x = 349;
            this.activedSkin.y = 393;
            this.activedSkin.parent || pane.addChild(this.activedSkin);
            this.txt_goldnotice.text = Globalization.getString("growPlane.2");
         }
         else
         {
            _loc3_ = XmlManager.getXml("growReward").children()[0];
            this.btn_active.enabled = MainData.getInstance().userData.vip >= int(_loc3_.@needVip);
            this.btn_active.visible = true;
            if(this.btn_active.enabled)
            {
               this.txt_goldnotice.text = Globalization.getString("growPlane.3");
            }
            else
            {
               _loc4_ = VIPManager.instance.getVIPDataByVIP(int(_loc3_.@needVip)).rechargeValue - MainData.getInstance().userData.charge_gold;
               this.txt_goldnotice.htmlText = StringUtil.substitute(Globalization.getString("growPlane.4"),_loc4_);
               _loc5_ = int(this.txt_goldnotice.text.indexOf(" "));
               this.vipSkin = UIManager.getUISkin("v" + int(_loc3_.@needVip));
               this.vipSkin.x = (776 - this.txt_goldnotice.textWidth) / 2 + this.txt_goldnotice.getCharBoundaries(_loc5_).x - this.vipSkin.width - 4;
               this.vipSkin.y = 341;
               pane.addChild(this.vipSkin);
            }
         }
         this.freshPageInfo();
      }
      
      public function freshRecievedInfo(param1:int) : void
      {
         var _loc2_:GrowSlot = this.box.getChildByName(param1.toString()) as GrowSlot;
         _loc2_ && _loc2_.recieved();
      }
      
      private function recieveHandler(param1:MouseEvent) : void
      {
         dispatchEvent(new DataEvent("recieveReward",false,false,param1.currentTarget.parent.name));
      }
      
      override public function dispose() : void
      {
         super.dispose();
         AppFacade.instance.removeMediator(GrowPlaneMediator.NAME);
      }
   }
}

