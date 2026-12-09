package splitEquip.view
{
   import flash.events.MouseEvent;
   import game.events.BaseEvent;
   import game.manager.AssetManager;
   import game.manager.UIManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.button.CheckBox;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.window.PopUpWindow;
   import util.Globalization;
   
   public class AutoSplitEquipWin extends PopUpWindow
   {
      
      public static const NAME:String = "AutoSplitEquipWin";
      
      private var radio1:CheckBox;
      
      private var radio2:CheckBox;
      
      private var radio3:CheckBox;
      
      private var btn_startExchange:Button;
      
      public function AutoSplitEquipWin(param1:Array)
      {
         super(284,180);
         setTitleImageData(AssetManager.getImgData("exchange_autoTitle"));
         var _loc2_:UISkin = UIManager.getUISkin("group_bg");
         _loc2_.setSize(256,104);
         _loc2_.x = 8;
         pane.addChild(_loc2_);
         var _loc3_:Label = new Label("",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         _loc3_.autoSize = "center";
         _loc3_.x = 10;
         _loc3_.y = 6;
         _loc3_.width = 242;
         _loc3_.htmlText = Globalization.getString("split.12");
         pane.addChild(_loc3_);
         _loc2_ = UIManager.getUISkin("split_line2");
         _loc2_.width = 242;
         _loc2_.x = 16;
         _loc2_.y = 46;
         pane.addChild(_loc2_);
         var _loc4_:String = "autoSplitType";
         this.radio1 = new CheckBox(Globalization.getString("split.13"),TextFormatLib.format_0xFF0000_12px,UIManager.getMultiUISkin("btn_check"));
         this.radio1.x = 30;
         this.radio1.y = 66;
         this.radio1.isCheck = param1.indexOf(5) != -1;
         pane.addChild(this.radio1);
         this.radio2 = new CheckBox(Globalization.getString("split.14"),TextFormatLib.format_0xffcc00_12px,UIManager.getMultiUISkin("btn_check"));
         this.radio2.x = 110;
         this.radio2.y = 66;
         this.radio2.isCheck = param1.indexOf(4) != -1;
         pane.addChild(this.radio2);
         this.radio3 = new CheckBox(Globalization.getString("split.15"),TextFormatLib.format_0x00a8ff_12px,UIManager.getMultiUISkin("btn_check"));
         this.radio3.x = 190;
         this.radio3.y = 66;
         this.radio3.isCheck = param1.indexOf(3) != -1;
         pane.addChild(this.radio3);
         this.btn_startExchange = new Button(Globalization.getString("split.16"),TextFormatLib.format_0xFFB932_12px,80,UIManager.getMultiUISkin("btn_topMenu"));
         this.btn_startExchange.x = 97;
         this.btn_startExchange.y = 110;
         this.btn_startExchange.setTextOffset(0,-2);
         pane.addChild(this.btn_startExchange);
         this.btn_startExchange.addEventListener(MouseEvent.CLICK,this.startExchangeHandler);
      }
      
      private function startExchangeHandler(param1:MouseEvent) : void
      {
         var _loc2_:Array = null;
         param1.stopImmediatePropagation();
         if(Boolean(this.radio1.isCheck) || Boolean(this.radio2.isCheck) || Boolean(this.radio3.isCheck))
         {
            _loc2_ = [];
            if(this.radio1.isCheck)
            {
               _loc2_.push(5);
            }
            if(this.radio2.isCheck)
            {
               _loc2_.push(4);
            }
            if(this.radio3.isCheck)
            {
               _loc2_.push(3);
            }
            dispatchEvent(new BaseEvent("ExchangeEvent",_loc2_));
            return;
         }
         AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
            "text":Globalization.getString("split.17"),
            "textFormat":TextFormatLib.format_0xFF0000_14px
         });
      }
   }
}

