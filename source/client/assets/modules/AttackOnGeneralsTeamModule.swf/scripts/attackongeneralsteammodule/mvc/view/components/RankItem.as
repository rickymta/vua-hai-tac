package attackongeneralsteammodule.mvc.view.components
{
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   
   public class RankItem extends UISprite
   {
      
      public var type:Label;
      
      public var week_name:Label;
      
      public var award:Label;
      
      public function RankItem()
      {
         super();
         this.type = new Label("",TextFormatLib.format_0xFFFFFF_14px,[FilterLib.glow_0x272727]);
         this.type.y = 10;
         addChild(this.type);
         this.week_name = new Label("",TextFormatLib.format_0xFFFFFF_14px,[FilterLib.glow_0x272727]);
         this.week_name.x = 30;
         this.week_name.y = 10;
         addChild(this.week_name);
         this.award = new Label("",TextFormatLib.format_0xFFFFFF_14px,[FilterLib.glow_0x272727]);
         this.award.x = 150;
         this.award.y = 10;
         addChild(this.award);
      }
      
      public function setData(param1:Object, param2:int) : void
      {
         this.type.text = String(param1.rank);
         this.week_name.text = param1.uname;
         this.award.text = param1.week_score;
         if(int(this.type.text) == 1)
         {
            this.type.textColor = 16711680;
            this.week_name.textColor = 16711680;
            this.award.textColor = 16711680;
         }
         else if(int(this.type.text) == 2)
         {
            this.type.textColor = 47871;
            this.week_name.textColor = 47871;
            this.award.textColor = 47871;
         }
         else if(int(this.type.text) == 3)
         {
            this.type.textColor = 16760832;
            this.week_name.textColor = 16760832;
            this.award.textColor = 16760832;
         }
      }
   }
}

