package controler.animation.baseAction
{
   import game.data.MainData;
   import model.PlayerListModel;
   import model.PlayerModel;
   
   public class BaseActionForShowHpChangeAnimation extends BaseAction implements IIgnorable
   {
      
      private var _uid:uint;
      
      private var _hpChange:int;
      
      public function BaseActionForShowHpChangeAnimation(param1:uint, param2:int)
      {
         super();
         this._uid = param1;
         this._hpChange = param2;
      }
      
      override public function start() : void
      {
         var _loc2_:Number = NaN;
         var _loc1_:PlayerModel = PlayerListModel.instance.indexPlayer(this._uid);
         if(Boolean(_loc1_ && _loc1_.playerUI) && Boolean(_loc1_.playerUI.bloodBar) && Boolean(_loc1_.playerUI.bloodBar.parent))
         {
            if(Boolean(MainData.getInstance().manlyData.judeAfterTwoManlyHero(_loc1_.playerUI.curHeroHtid)) || Boolean(MainData.getInstance().manlyData.judeHeroInPushTower(_loc1_.playerUI.curHeroHtid)))
            {
               _loc1_.playerUI.strongBloodBar.updateValue(_loc1_.currentHP,_loc1_.maxHP,true);
            }
            else
            {
               _loc1_.playerUI.bloodBar.updateProgressByVal(_loc1_.currentHP,_loc1_.maxHP,true);
            }
         }
         this.dispatchCompleteEvent();
      }
   }
}

