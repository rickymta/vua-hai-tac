package grow.view
{
   import game.manager.UIManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mx.utils.StringUtil;
   import util.Globalization;
   import util.createLabel;
   
   public class GrowSlot extends UISprite
   {
      
      public var btn_recieve:Button;
      
      public function GrowSlot(param1:UISkin, param2:int, param3:int, param4:Boolean, param5:int, param6:Boolean)
      {
         var _loc8_:Label = null;
         super();
         var _loc7_:UISkin = UIManager.getUISkin("descBorder");
         _loc7_.setSize(144,110);
         addChild(_loc7_);
         if(param1)
         {
            param1.x = 2;
            param1.y = 2;
            addChild(param1);
         }
         if(param4)
         {
            _loc7_ = UIManager.getUISkin("receieved");
            _loc7_.x = 82;
            addChild(_loc7_);
         }
         else if(param5 >= param2 && param6)
         {
            this.btn_recieve = new Button(Globalization.getString("growPlane.7"),TextFormatLib.format_0x00FF00_12px,68,UIManager.getMultiUISkin("btn_topMenu"));
            this.btn_recieve.setTextOffset(0,-1);
            this.btn_recieve.x = 38;
            this.btn_recieve.y = 86;
            this.btn_recieve.setToolTip(StringUtil.substitute(Globalization.getString("growPlane.9"),param3));
            addChild(this.btn_recieve);
         }
         else
         {
            _loc7_ = UIManager.getUISkin("text_bg_2");
            _loc7_.setSize(140,16);
            _loc7_.x = 1;
            _loc7_.y = 92;
            addChild(_loc7_);
            _loc8_ = createLabel("",0,88,140,this,"center");
            _loc8_.htmlText = StringUtil.substitute(Globalization.getString("growPlane.1"),param2,param3);
         }
      }
      
      public function recieved() : void
      {
         this.btn_recieve && this.btn_recieve.parent && removeChild(this.btn_recieve);
         this.btn_recieve && this.btn_recieve.dispose();
         this.btn_recieve = null;
         var _loc1_:UISkin = UIManager.getUISkin("receieved");
         _loc1_.x = 82;
         addChild(_loc1_);
      }
   }
}

