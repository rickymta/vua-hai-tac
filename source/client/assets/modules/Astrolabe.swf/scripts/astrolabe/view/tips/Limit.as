package astrolabe.view.tips
{
   import game.manager.XmlManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class Limit extends UISprite
   {
      
      private var _labelNum:int;
      
      private var title:Label;
      
      private var transfer:Label;
      
      private var userLv:Label;
      
      private var limits:Vector.<Label>;
      
      public function Limit()
      {
         super();
         this.title = new Label(Globalization.getString("AstrolabeDowerStarTip.3"),TextFormatLib.format_0xFFB932_12px);
         this.addChild(this.title);
         this.title.visible = false;
         this.transfer = new Label("",TextFormatLib.format_0xFFB932_12px);
         this.addChild(this.transfer);
         this.transfer.visible = false;
         this.userLv = new Label("",TextFormatLib.format_0xFFB932_12px);
         this.userLv.visible = false;
         this.addChild(this.userLv);
         this.limits = Vector.<Label>([]);
      }
      
      public function get labelNum() : int
      {
         return this._labelNum;
      }
      
      public function setContent(param1:XML) : void
      {
         var strings:Array;
         var i:int;
         var label:Label = null;
         var limitstarXMl:XML = null;
         var starXMl:XML = param1;
         this.clear();
         this.title.visible = true;
         if(starXMl.@astOpenUserOcc != "")
         {
            this.transfer.visible = true;
            this.transfer.htmlText = StringUtil.substitute(Globalization.getString("AstrolabeDowerStarTip.4"),starXMl.@astOpenUserOcc);
            this._labelNum += 1;
            this.transfer.y = 20 * this._labelNum;
         }
         if(starXMl.@astOpenUserLevel != "")
         {
            this.userLv.visible = true;
            this.userLv.htmlText = StringUtil.substitute(Globalization.getString("AstrolabeDowerStarTip.5"),starXMl.@astOpenUserLevel);
            this._labelNum += 1;
            this.userLv.y = 20 * this._labelNum;
         }
         strings = String(starXMl.@astOpenPremiss).split(",");
         i = 0;
         while(i < strings.length)
         {
            label = new Label("",TextFormatLib.format_0xFFB932_12px);
            if(String(strings[i]).split("|")[0] == "-1")
            {
               label.htmlText = StringUtil.substitute(Globalization.getString("AstrolabeDowerStarTip.6"),Globalization.getString("AstrolabeDowerStarTip.7"),String(strings[i]).split("|")[1]);
            }
            else
            {
               limitstarXMl = XmlManager.starts.elements().(@astId == String(strings[i]).split("|")[0])[0];
               label.htmlText = StringUtil.substitute(Globalization.getString("AstrolabeDowerStarTip.6"),limitstarXMl.@astName,String(strings[i]).split("|")[1]);
            }
            this._labelNum += 1;
            label.y = 20 * this._labelNum;
            this.addChild(label);
            this.limits.push(label);
            i++;
         }
         this._labelNum += 1;
      }
      
      public function clear() : void
      {
         this._labelNum = 0;
         this.title.visible = false;
         this.transfer.visible = false;
         this.userLv.visible = false;
         while(this.limits.length > 0)
         {
            this.removeChild(this.limits.pop());
         }
      }
   }
}

