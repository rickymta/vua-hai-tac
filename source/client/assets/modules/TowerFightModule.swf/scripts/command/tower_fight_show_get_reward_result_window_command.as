package command
{
   import gameData.requestStruck.RequestGetGift;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.slot.Slot;
   import mmo.ui.control.slot.SlotItem;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   import view.GetRewardResultWindowOfTowerFight;
   
   public class tower_fight_show_get_reward_result_window_command extends SimpleCommand
   {
      
      public function tower_fight_show_get_reward_result_window_command()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc3_:GetRewardResultWindowOfTowerFight = null;
         var _loc4_:uint = 0;
         var _loc5_:int = 0;
         var _loc6_:Slot = null;
         var _loc7_:SlotItem = null;
         var _loc8_:int = 0;
         var _loc2_:RequestGetGift = param1.getBody() as RequestGetGift;
         if(_loc2_)
         {
            _loc3_ = new GetRewardResultWindowOfTowerFight();
            if(Boolean(_loc2_.items) && Boolean(_loc2_.items.length))
            {
               _loc4_ = _loc2_.items.length;
               _loc5_ = 0;
               while(_loc5_ < _loc4_)
               {
                  _loc6_ = new Slot();
                  _loc3_.box.addChild(_loc6_);
                  _loc7_ = new SlotItem();
                  _loc7_.item = _loc2_.items[_loc5_];
                  _loc7_.num = _loc2_.items[_loc5_].item_num;
                  _loc6_.setItem(_loc7_,false,false,false,false);
                  _loc5_++;
               }
            }
            _loc3_.getBellyValue.text = _loc2_.belly.toString();
            _loc3_.getElementStoneValue.text = _loc2_.elementStone.toString();
            _loc3_.getEnergyStoneValue.text = _loc2_.energyStone.toString();
            _loc3_.getExpValue.text = _loc2_.exp.toString();
            if(Boolean(_loc2_.hideLevelInfo) && Boolean(_loc2_.hideLevelInfo.length))
            {
               _loc8_ = 0;
               while(_loc8_ < _loc2_.hideLevelInfo.length)
               {
                  if(_loc8_ != 0)
                  {
                     _loc3_.addHideLevelHistory(_loc2_.hideLevelInfo[_loc8_].name,"\n");
                  }
                  else
                  {
                     _loc3_.addHideLevelHistory(_loc2_.hideLevelInfo[_loc8_].name,"");
                  }
                  _loc8_++;
               }
            }
            _loc3_.refreshInfo();
            if(PopUpCenter.containsWin(GetRewardResultWindowOfTowerFight.name))
            {
               PopUpCenter.removePopUp(GetRewardResultWindowOfTowerFight.name);
            }
            PopUpCenter.addPopUp(GetRewardResultWindowOfTowerFight.name,_loc3_,true,true,_loc2_);
         }
      }
   }
}

