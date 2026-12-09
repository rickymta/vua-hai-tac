package underGround.view.ui
{
   import flash.events.Event;
   import flash.events.MouseEvent;
   import game.data.MainData;
   import game.manager.UIManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.input.TextInput;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.slot.Slot;
   import mmo.ui.control.slot.SlotTemplete;
   import mmo.ui.control.window.PopUpWindow;
   import util.Globalization;
   
   public class StartPriceEnterWin extends PopUpWindow
   {
      
      public static const NAME:String = "StartPriceEnterWin";
      
      private var compBg:UISkin;
      
      private var littleBg:UISkin;
      
      private var stItem:Slot;
      
      private var itNameLb:Label;
      
      private var currLb:Label;
      
      private var startLb:Label;
      
      private var enterPriceLb:Label;
      
      private var warnLb:Label;
      
      private var enterText:TextInput;
      
      private var goldNum:Label;
      
      private var goldLimit:int;
      
      private var startGoldEnterNum:int;
      
      private var confirmBtn:Button;
      
      private var cancelBtn:Button;
      
      private var enterId:int;
      
      private var enterIndexId:int;
      
      public function StartPriceEnterWin()
      {
         super(415,285);
         this.initUI();
      }
      
      private function initUI() : void
      {
         this.compBg = UIManager.getUISkin("group_bg");
         this.compBg.width = 390;
         this.compBg.height = 210;
         this.compBg.x = 10;
         this.compBg.y = 30;
         addChild(this.compBg);
         this.littleBg = UIManager.getUISkin("underGround_littlebg");
         this.littleBg.width = 360;
         this.littleBg.height = 165;
         this.littleBg.x = this.compBg.x + 12;
         this.littleBg.y = this.compBg.y + 13;
         addChild(this.littleBg);
         this.currLb = new Label(Globalization.getString("underGroundShop.25"),TextFormatLib.format_0xffed89_14px);
         this.currLb.x = this.littleBg.x + 136;
         this.currLb.y = this.littleBg.y + 10;
         addChild(this.currLb);
         this.stItem = new Slot();
         this.stItem.x = this.littleBg.x + 92;
         this.stItem.y = this.littleBg.y + 37;
         addChild(this.stItem);
         this.itNameLb = new Label("",TextFormatLib.format_0xffed89_14px);
         this.itNameLb.x = this.littleBg.x + 157;
         this.itNameLb.y = this.littleBg.y + 53;
         addChild(this.itNameLb);
         this.startLb = new Label(Globalization.getString("underGroundShop.26"),TextFormatLib.format_0x00FF00_14px);
         this.startLb.x = this.littleBg.x + 95;
         this.startLb.y = this.littleBg.y + 96;
         addChild(this.startLb);
         var _loc1_:UISkin = UIManager.getUISkin("pane_normal");
         _loc1_.width = 76;
         _loc1_.height = 22;
         _loc1_.x = this.littleBg.x + 182;
         _loc1_.y = this.littleBg.y + 93;
         addChild(_loc1_);
         var _loc2_:UISkin = UIManager.getUISkin("gold");
         _loc2_.x = _loc1_.x + 10;
         _loc2_.y = _loc1_.y + 5;
         addChild(_loc2_);
         this.goldNum = new Label("",TextFormatLib.format_0xffed89_12px);
         this.goldNum.x = _loc1_.x + 27;
         this.goldNum.y = _loc1_.y + 4;
         addChild(this.goldNum);
         this.enterPriceLb = new Label(Globalization.getString("underGroundShop.27"),TextFormatLib.format_0x00FF00_14px);
         this.enterPriceLb.x = this.littleBg.x + 67;
         this.enterPriceLb.y = this.startLb.y + 32;
         addChild(this.enterPriceLb);
         this.warnLb = new Label(Globalization.getString("underGroundShop.28"),TextFormatLib.format_0xFF0000_12px);
         this.warnLb.x = this.littleBg.x + 87;
         this.warnLb.y = this.littleBg.y + 170;
         addChild(this.warnLb);
         this.enterText = new TextInput("",50,TextFormatLib.format_0xffed89_12px);
         this.enterText.x = this.littleBg.x + 182;
         this.enterText.y = this.littleBg.y + 127;
         this.enterText.width = 77;
         this.enterText.restrict = "0-9";
         this.enterText.addEventListener(Event.CHANGE,this.enterGoldHandler);
         addChild(this.enterText);
         this.confirmBtn = new Button(Globalization.getString("Gl.161"),TextFormatLib.format_0xffed89_12px,85);
         this.confirmBtn.x = this.littleBg.x + 92;
         this.confirmBtn.y = this.littleBg.y + 201;
         addChild(this.confirmBtn);
         this.confirmBtn.addEventListener(MouseEvent.CLICK,this.confirmBtnHandler);
         this.cancelBtn = new Button(Globalization.getString("Globalization.38"),TextFormatLib.format_0xffed89_12px,85);
         this.cancelBtn.x = this.confirmBtn.x + 112;
         this.cancelBtn.y = this.confirmBtn.y;
         addChild(this.cancelBtn);
         this.cancelBtn.addEventListener(MouseEvent.CLICK,this.cancelBtnHandler);
      }
      
      private function confirmBtnHandler(param1:MouseEvent) : void
      {
         var _loc2_:String = null;
         if(this.startGoldEnterNum < this.goldLimit)
         {
            _loc2_ = Globalization.getString("underGroundShop.29");
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":_loc2_,
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
            return;
         }
         AppFacade.instance.sendNotification(NoticeConst.TO_START_ENTERPRICE,{
            "id":this.enterId,
            "index_id":this.enterIndexId,
            "addGold":this.startGoldEnterNum
         });
      }
      
      private function cancelBtnHandler(param1:MouseEvent) : void
      {
         PopUpCenter.removePopUp(StartPriceEnterWin.NAME);
      }
      
      private function enterGoldHandler(param1:Event) : void
      {
         var _loc2_:int = int(param1.currentTarget.text);
         var _loc3_:Number = Number(MainData.getInstance().userData.gold_num);
         if(_loc2_ > _loc3_)
         {
            _loc2_ = _loc3_;
         }
         this.startGoldEnterNum = _loc2_;
         this.enterText.text = "" + _loc2_;
      }
      
      public function setPriceInfo(param1:Object) : void
      {
         this.enterId = param1.id;
         this.enterIndexId = param1.index_id;
         this.goldLimit = param1.enterStartPrice;
         this.goldNum.text = String(param1.enterStartPrice);
         var _loc2_:SlotTemplete = new SlotTemplete();
         _loc2_.tempID = param1.enterItemId;
         _loc2_.num = param1.enterItemNum;
         this.itNameLb.text = param1.itNameLb.text;
         this.stItem.setItem(_loc2_,false,false,false,false);
      }
   }
}

