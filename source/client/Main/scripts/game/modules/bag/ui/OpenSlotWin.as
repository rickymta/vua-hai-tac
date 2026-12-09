package game.modules.bag.ui
{
   import flash.events.MouseEvent;
   import flash.text.TextFormat;
   import game.manager.UIManager;
   import game.modules.pet.mvc.view.mc.DescRadioButton;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.window.PopUpWindow;
   import mmo.utils.Guid;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class OpenSlotWin extends PopUpWindow
   {
      
      public static const TYPE_ITEM:int = 1;
      
      public static const TYPE_GOLD:int = 2;
      
      public static const NAME:String = "game.modules.bag.ui.OpenSlotWin";
      
      private var label_desc:Label;
      
      private var btn_Item:DescRadioButton;
      
      private var btn_gold:DescRadioButton;
      
      private var _grid:int;
      
      private var _needGold:int;
      
      private var _callBack:Function;
      
      private var btn_ok:Button;
      
      private var btn_cancel:Button;
      
      private var type:int;
      
      private var cost:int;
      
      public function OpenSlotWin()
      {
         super(350,210);
         pane.y -= 10;
         var _loc1_:UISkin = UIManager.getUISkin("pane_bg_light");
         _loc1_.setSize(335,166);
         pane.addChild(_loc1_);
         var _loc2_:TextFormat = TextFormatLib.format_0xFFB932_12px;
         _loc2_.leading = 10;
         this.label_desc = new Label("",_loc2_,[FilterLib.glow_0x272727]);
         _loc2_.leading = 0;
         this.label_desc.autoSize = "center";
         this.label_desc.y = 10;
         this.label_desc.x = 0;
         this.label_desc.width = 330;
         this.label_desc.multiline = true;
         pane.addChild(this.label_desc);
         var _loc3_:String = Guid.getUID();
         this.btn_Item = new DescRadioButton(Globalization.getString("bag.56"),TextFormatLib.format_0xFFED89_12px,TextFormatLib.format_0xFFB932_12px,_loc3_);
         this.btn_Item.x = 14;
         this.btn_Item.y = 58;
         pane.addChild(this.btn_Item);
         this.btn_gold = new DescRadioButton(Globalization.getString("bag.55"),TextFormatLib.format_0xFFF600_12px,TextFormatLib.format_0xFFB932_12px,_loc3_);
         this.btn_gold.x = 14;
         this.btn_gold.y = 88;
         pane.addChild(this.btn_gold);
         this.btn_ok = new Button(Globalization.queding,TextFormatLib.format_0xFFB932_12px,68);
         this.btn_ok.x = 83;
         this.btn_ok.y = 124;
         pane.addChild(this.btn_ok);
         this.btn_cancel = new Button(Globalization.quxiao,TextFormatLib.format_0xFFB932_12px,68);
         this.btn_cancel.x = 187;
         this.btn_cancel.y = 124;
         pane.addChild(this.btn_cancel);
         this.btn_Item.addEventListener(MouseEvent.CLICK,this.clickRadioHandler);
         this.btn_gold.addEventListener(MouseEvent.CLICK,this.clickRadioHandler);
         this.btn_ok.addEventListener(MouseEvent.CLICK,this.clickOKHandler);
         this.btn_cancel.addEventListener(MouseEvent.CLICK,this.cancelHandler);
      }
      
      private function cancelHandler(param1:MouseEvent) : void
      {
         close();
      }
      
      private function clickOKHandler(param1:MouseEvent) : void
      {
         this._callBack && this._callBack(this.type,this.cost,this._grid);
         close();
      }
      
      private function clickRadioHandler(param1:MouseEvent) : void
      {
         param1.stopImmediatePropagation();
         switch(param1.currentTarget)
         {
            case this.btn_Item:
               this.type = TYPE_ITEM;
               this.cost = this._grid;
               break;
            case this.btn_gold:
               this.type = TYPE_GOLD;
               this.cost = this._needGold;
               break;
            default:
               return;
         }
      }
      
      public function setData(param1:int, param2:int, param3:int, param4:String, param5:Function = null, param6:int = 1) : void
      {
         this._needGold = param2;
         this._grid = param1;
         this._callBack = param5;
         if(param6 == 1)
         {
            this.label_desc.htmlText = StringUtil.substitute(Globalization.getString("bag.54"),"<font color=\'#00ff00\'>" + param1 + "</font>");
         }
         else
         {
            this.label_desc.htmlText = StringUtil.substitute(Globalization.getString("bag.82"),"<font color=\'#00ff00\'>" + param1 + "</font>");
         }
         var _loc7_:String = "";
         if(param3 >= param1)
         {
            _loc7_ = "#00ff00";
         }
         else
         {
            _loc7_ = "#ff0000";
         }
         param4 = " <font color=\'#00a8ff\' size=\'14\'>  [" + param4 + "]  </font> " + "<font color=\'" + _loc7_ + "\'>" + param3 + "/" + param1 + "</font>";
         this.btn_gold.setCost(StringUtil.substitute(Globalization.getString("pet.11"),"<font color=\'#fff600\'>" + param2 + "</font>"));
         this.btn_Item.setCost(StringUtil.substitute(Globalization.getString("pet.35"),"<font color=\'#00a8ff\'>" + param4 + "</font>"));
         this.btn_gold.dispatchEvent(new MouseEvent(MouseEvent.CLICK));
      }
   }
}

