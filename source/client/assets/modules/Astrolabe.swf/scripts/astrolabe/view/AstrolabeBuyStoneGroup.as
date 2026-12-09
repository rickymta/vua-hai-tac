package astrolabe.view
{
   import astrolabe.view.utils.TextureName;
   import flash.text.TextFieldAutoSize;
   import game.manager.UIManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import util.Globalization;
   
   public class AstrolabeBuyStoneGroup extends UISprite
   {
      
      private var bg:UISkin;
      
      private var _getStoneNum:Label;
      
      private var _costNum:Label;
      
      public function AstrolabeBuyStoneGroup(param1:String, param2:String, param3:String, param4:String, param5:String)
      {
         super();
         this.bg = addChild(UIManager.getUISkin(param1)) as UISkin;
         this.bg.x = 5;
         this.bg.y = 30 - this.bg.bitmapData.height;
         var _loc6_:UISkin = addChild(UIManager.getUISkin(TextureName.TEXT_BG)) as UISkin;
         _loc6_.setSize(50,18);
         _loc6_.x = 25;
         _loc6_.y = 12;
         this._getStoneNum = addChild(new Label("",TextFormatLib.format_0xffb932_12px_verdana_center,null,true)) as Label;
         this._getStoneNum.x = 35;
         this._getStoneNum.y = 12;
         var _loc7_:Button = addChildAt(new Button(Globalization.getString(param2),null,78,UIManager.getMultiUISkin(param3)),0) as Button;
         _loc7_.x = 2;
         _loc7_.y = 30;
         _loc7_.name = param4;
         var _loc8_:UISkin = addChild(UIManager.getUISkin(TextureName.TEXT_BG)) as UISkin;
         _loc8_.setSize(74,18);
         _loc8_.x = 4;
         _loc8_.y = 65;
         var _loc9_:UISkin = addChild(UIManager.getUISkin(param5)) as UISkin;
         _loc9_.x = 5;
         _loc9_.y = 66;
         this._costNum = addChild(new Label("",TextFormatLib.format_0xffb932_12px_verdana_center)) as Label;
         this._costNum.x = 12;
         this._costNum.y = 65;
         this._costNum.autoSize = TextFieldAutoSize.CENTER;
         this._costNum.width = 70;
      }
      
      public function setNum(param1:String, param2:String) : void
      {
         this._getStoneNum.text = param1;
         this._costNum.text = param2;
      }
   }
}

