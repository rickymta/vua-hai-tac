package team.mediator
{
   import game.data.MainData;
   import game.data.PirateMediator;
   import game.items.framework.items.ItemFactory;
   import team.ui.TeamAttackByGoldWindow;
   
   public class TeamAttackByGoldMediator extends PirateMediator
   {
      
      public static const NAME:String = "TeamAttackByGoldMediator";
      
      private var _vc:TeamAttackByGoldWindow;
      
      public function TeamAttackByGoldMediator(param1:TeamAttackByGoldWindow = null)
      {
         super(NAME,param1);
         this._vc = param1;
         this._vc.showHander = this.showHander;
      }
      
      override public function onRemove() : void
      {
         super.onRemove();
         this._vc = null;
      }
      
      private function showHander(param1:* = null) : void
      {
         var _loc5_:* = undefined;
         var _loc6_:* = undefined;
         var _loc7_:* = undefined;
         var _loc8_:Object = null;
         var _loc9_:* = undefined;
         var _loc2_:Array = param1 as Array;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         for each(_loc5_ in _loc2_)
         {
            _loc6_ = _loc5_.reward;
            _loc4_ += _loc6_.experience;
            _loc3_ += _loc6_.exp;
            if(Boolean(_loc6_.equip) && Boolean(_loc6_.equip.item) && _loc6_.equip.item.length > 0)
            {
               for each(_loc7_ in _loc6_.equip.item)
               {
                  this._vc.list.addItem(_loc7_.item_template_id);
               }
            }
            if(Boolean(_loc6_.equip) && Boolean(_loc6_.equip.item) && Boolean(_loc6_.equip.bag))
            {
               _loc8_ = _loc6_.equip.bag;
               if(_loc8_)
               {
                  for(_loc9_ in _loc8_)
                  {
                     MainData.getInstance().bagData.setGridItem(int(_loc9_),ItemFactory.creatItem(_loc8_[_loc9_]));
                  }
               }
            }
         }
         this._vc.exp.text = _loc3_.toString();
         this._vc.expericne.text = _loc4_.toString();
         MainData.getInstance().userData.experience_num = MainData.getInstance().userData.experience_num + _loc4_;
      }
   }
}

