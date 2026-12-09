package astrolabe.view.tips
{
   import flash.utils.Dictionary;
   import game.data.MainData;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class Propertys extends UISprite
   {
      
      private var _labelNum:int = 0;
      
      private var title:Label;
      
      private var propertyLabels:Vector.<Label>;
      
      public function Propertys(param1:String = "")
      {
         super();
         this.title = new Label(param1,TextFormatLib.format_0xFFB932_12px);
         this.addChild(this.title);
         this.propertyLabels = Vector.<Label>([]);
      }
      
      public function get labelNum() : int
      {
         return this._labelNum;
      }
      
      public function setContent(param1:Dictionary) : void
      {
         var _loc3_:Vector.<String> = null;
         var _loc4_:* = undefined;
         var _loc5_:Label = null;
         this.clear();
         this.title.visible = true;
         var _loc2_:int = 1;
         for(_loc4_ in param1)
         {
            if(_loc4_ != "")
            {
               _loc5_ = new Label("",TextFormatLib.format_0xFFB932_12px);
               _loc3_ = MainData.getInstance().astrolabeData.attrByID[_loc4_];
               _loc5_.htmlText = StringUtil.substitute(Globalization.getString("AstrolabeProperty.1"),_loc3_[1],MainData.getInstance().astrolabeData.getfiniteDecimals(param1[_loc4_] / int(_loc3_[3]),int(_loc3_[5])) + (int(_loc3_[2]) ? "%" : ""));
               _loc5_.y = 20 * _loc2_;
               _loc2_++;
               this.addChild(_loc5_);
               this.propertyLabels.push(_loc5_);
            }
         }
         this._labelNum = _loc2_ - 1;
      }
      
      public function clear() : void
      {
         this.title.visible = false;
         while(this.propertyLabels.length > 0)
         {
            this.removeChild(this.propertyLabels.pop());
         }
      }
   }
}

