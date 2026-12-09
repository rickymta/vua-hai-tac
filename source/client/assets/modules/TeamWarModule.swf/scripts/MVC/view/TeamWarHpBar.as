package MVC.view
{
   import mmo.ui.control.UISkin;
   import mmo.ui.control.progressBar.ProgressBar;
   
   public final class TeamWarHpBar extends ProgressBar
   {
      
      public function TeamWarHpBar(param1:UISkin = null, param2:UISkin = null, param3:int = 120)
      {
         super(param1,param2,param3);
         if(Boolean(this.proSkin) && Boolean(this.bgSkin))
         {
            this.setChildIndex(this.proSkin,1);
            if(this.proSkin.height != this.bgSkin.height)
            {
               if(this.proSkin.height < this.bgSkin.height)
               {
                  this.proSkin.y += (this.bgSkin.height - this.proSkin.height) / 2;
               }
            }
         }
      }
   }
}

