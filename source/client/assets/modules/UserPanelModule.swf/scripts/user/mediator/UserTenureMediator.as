package user.mediator
{
   import flash.events.DataEvent;
   import flash.events.MouseEvent;
   import game.data.MainData;
   import game.data.PirateMediator;
   import game.modules.user.view.HeroInfoBoard.heroInfoPanel.roleHeroTransfor.NumberHelper;
   import game.mvc.NoticeConst;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.UISprite;
   import user.commands.GetGiftByCodeCommand;
   import user.view.userInfoBox.PacksWindow;
   import user.view.userInfoBox.UserTenurePanel;
   import util.ChineseString;
   import util.Globalization;
   
   public class UserTenureMediator extends PirateMediator
   {
      
      public static const NAME:String = "user.mediator.UserTenureMediator";
      
      public function UserTenureMediator(param1:Object = null)
      {
         super(NAME,param1);
         UserTenurePanel(param1).btn_reCharge.addEventListener(MouseEvent.CLICK,this.reChargeMoney_Handler);
         UserTenurePanel(param1).btn_gift.addEventListener(MouseEvent.CLICK,this.getGiftPackage_Handler);
         checkDataAvialable(this.showDataHandler);
      }
      
      private function getGiftPackage_Handler(param1:MouseEvent) : void
      {
         var _loc2_:PacksWindow = null;
         if(PopUpCenter.containsWin(PacksWindow.NAME))
         {
            PopUpCenter.removePopUp(PacksWindow.NAME);
         }
         else
         {
            _loc2_ = new PacksWindow();
            _loc2_.addEventListener(PacksWindow.GET_PACKBYCODE,this.getPackByCodeHandler);
            PopUpCenter.addPopUp(PacksWindow.NAME,_loc2_,true);
         }
      }
      
      private function getPackByCodeHandler(param1:DataEvent) : void
      {
         sendNotification(NoticeConst.CS_GET_GIFTBYCODE,param1.data);
      }
      
      private function reChargeMoney_Handler(param1:MouseEvent) : void
      {
         sendNotification(NoticeConst.ONLINE_GIVE_GOLD,false);
      }
      
      private function showDataHandler() : void
      {
         MainData.getInstance().userData.bindSetter("belly_num",this.changeBelly_num_Handler);
         MainData.getInstance().userData.bindSetter("gold_num",this.changeGold_num_Handler);
         MainData.getInstance().userData.bindSetter("prestige_num",this.changePrestige_num_Handler);
         MainData.getInstance().userData.bindSetter("experience_num",this.changeExperience_num_Handler);
      }
      
      private function changeExperience_num_Handler(param1:Number) : void
      {
         UserTenurePanel(viewComponent).txt_experence.text = this.getValue(param1);
         UserTenurePanel(viewComponent).experence.setToolTip(Globalization.getString("user.31") + NumberHelper.getNumberString(param1,0),UISprite.LEFT_BOTTOM);
      }
      
      private function changePrestige_num_Handler(param1:Number) : void
      {
         UserTenurePanel(viewComponent).txt_prestige.text = this.getValue(param1);
         UserTenurePanel(viewComponent).prestige.setToolTip(Globalization.getString("user.32") + NumberHelper.getNumberString(param1,0),UISprite.LEFT_BOTTOM);
      }
      
      private function changeBelly_num_Handler(param1:Number) : void
      {
         UserTenurePanel(viewComponent).txt_belly.text = this.getValue(param1);
         UserTenurePanel(viewComponent).belly.setToolTip(Globalization.getString("user.33") + NumberHelper.getNumberString(param1,0),UISprite.LEFT_BOTTOM);
      }
      
      private function changeGold_num_Handler(param1:Number) : void
      {
         UserTenurePanel(viewComponent).txt_gold.text = this.getValue(param1);
         UserTenurePanel(viewComponent).gold.setToolTip(Globalization.getString("user.34") + NumberHelper.getNumberString(param1,0),UISprite.LEFT_BOTTOM);
      }
      
      override protected function dataSource() : Array
      {
         return [MainData.getInstance().userData];
      }
      
      private function getValue(param1:Number) : String
      {
         return ChineseString.numFloorToString(param1,100000);
      }
      
      override public function onRegister() : void
      {
         facade.registerCommand(NoticeConst.CS_GET_GIFTBYCODE,GetGiftByCodeCommand);
      }
      
      override public function onRemove() : void
      {
         facade.removeCommand(NoticeConst.CS_GET_GIFTBYCODE);
      }
   }
}

