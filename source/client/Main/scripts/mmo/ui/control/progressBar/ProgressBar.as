package mmo.ui.control.progressBar
{
   import game.manager.UIManager;
   import mmo.ui.control.UISkin;
   
   public class ProgressBar extends ProgressBarModel
   {
      
      public function ProgressBar(param1:UISkin = null, param2:UISkin = null, param3:int = 120, param4:int = 0, param5:int = 110)
      {
         super();
         this.proSkin = param1;
         this.bgSkin = param2;
         if(this.bgSkin)
         {
            this.bgSkin.width = param3;
            this.addChild(this.bgSkin);
         }
         if(!this.proSkin)
         {
            this.proSkin = UIManager.getUISkin("pro_green");
         }
         addChild(this.proSkin);
         addChild(lblPro);
         if(param4 == 1)
         {
            this.cueMaxLen = param5;
         }
         else
         {
            this.cueMaxLen = param3;
         }
         this.updateProgress(0);
      }
      
      public function skinPositionTo(param1:int, param2:int) : void
      {
         if(this.proSkin)
         {
            this.proSkin.x = param1;
            this.proSkin.y = param2;
         }
      }
   }
}

