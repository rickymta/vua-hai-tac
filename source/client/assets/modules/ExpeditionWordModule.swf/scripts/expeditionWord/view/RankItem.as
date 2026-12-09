package expeditionWord.view
{
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   
   public class RankItem extends UISprite
   {
      
      public var rank:Label;
      
      public var otherName:Label;
      
      public var passNum:Label;
      
      public var sp:UISprite;
      
      public function RankItem()
      {
         super();
         this.sp = new UISprite();
         addChild(this.sp);
         this.rank = new Label("",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.rank.x = 30;
         addChild(this.rank);
         this.otherName = new Label("",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.otherName.x = 77;
         this.sp.addChild(this.otherName);
         this.passNum = new Label("",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.passNum.x = 167;
         this.passNum.width = 50;
         this.passNum.autoSize = "center";
         addChild(this.passNum);
      }
      
      public function setData(param1:Object, param2:int) : void
      {
         this.rank.text = String(param2 + 1);
         this.otherName.text = param1.uname;
         this.sp.setToolTip(param1.servername);
         this.passNum.text = param1.point;
      }
   }
}

