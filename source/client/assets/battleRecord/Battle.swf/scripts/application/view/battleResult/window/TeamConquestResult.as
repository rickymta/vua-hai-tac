package application.view.battleResult.window
{
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.label.Label;
   
   public class TeamConquestResult extends LeiTaiSai
   {
      
      public var rewardsLabel:Label;
      
      public function TeamConquestResult()
      {
         super();
         areaBack.height += 5;
         addChild(this.rewardsLabel = new Label("",TextFormatLib.format_0xFFB932_12px));
         this.rewardsLabel.x = 60;
         this.rewardsLabel.y = 77;
      }
   }
}

