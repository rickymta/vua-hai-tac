package MVC.view.component.topListUI
{
   import model.toplist.ArenaLuckListItemModel;
   import util.DisplayHelper;
   
   public final class ArenaLastTimeLuckListItem extends ArenaLuckListItemUI
   {
      
      public function ArenaLastTimeLuckListItem(param1:ArenaLuckListItemModel = null)
      {
         super(param1);
      }
      
      override public function set data(param1:ArenaLuckListItemModel) : void
      {
         _data = param1;
         if(this.data != null)
         {
            this.mingCiValue.text = this.data.position;
            this.mingCiValue.x = 6;
            DisplayHelper.removeFromStage(this.mingZiValue);
            this.dengjiValue.text = this.data.gold.toString();
            this.dengjiValue.x = 50;
            if(this.sexImg)
            {
               DisplayHelper.removeFromStage(this.sexImg);
            }
         }
      }
   }
}

