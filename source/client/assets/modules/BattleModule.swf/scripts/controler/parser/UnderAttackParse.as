package controler.parser
{
   import controler.animation.ADT.AttackADT;
   import controler.animation.ADT.DefenseADT;
   import controler.animation.baseAction.IAction;
   import controler.animation.control.RunInOneTime;
   import model.PlayerModel;
   
   public class UnderAttackParse
   {
      
      public function UnderAttackParse()
      {
         super();
      }
      
      public static function generateUnderAttackInSameTime(param1:Vector.<DefenseADT>, param2:AttackADT) : IAction
      {
         var _loc5_:PlayerModel = null;
         var _loc3_:uint = param1.length;
         var _loc4_:RunInOneTime = new RunInOneTime();
         var _loc6_:uint = 0;
         while(_loc6_ < _loc3_)
         {
            _loc4_.pushOneCommand(BaseDefenseParse.getOneUnderAttackerActions(param1[_loc6_],param2));
            _loc6_++;
         }
         return _loc4_;
      }
   }
}

