package game.data.copy
{
   import game.xmlParsers.copy.AbstractCopy;
   import game.xmlParsers.copy.Army;
   import game.xmlParsers.copy.CopyManager;
   
   public class EliteCopyInfo extends AbstractCopyInfo
   {
      
      public function EliteCopyInfo(param1:Object)
      {
         super(param1);
      }
      
      override protected function getCopyBornArmies() : Array
      {
         return this.copy.armies;
      }
      
      override public function get copy() : AbstractCopy
      {
         return CopyManager.getEliteCopy(copyID);
      }
      
      public function defeatArmy(param1:uint, param2:int) : void
      {
         var _loc3_:int = 0;
         var _loc4_:String = param1.toString();
         if(isNaN(_defeatMap[param1]))
         {
            _defeatMap[param1] = 1;
         }
         else
         {
            ++_defeatMap[param1];
         }
         if(isNaN(_appraisalMap[param1]))
         {
            _appraisalMap[param1] = MIN_APPRAISE;
         }
         _appraisalMap[param1] = Math.min(_appraisalMap[param1],param2);
         var _loc5_:Army = CopyManager.getArmy(param1);
         if(_defeatArmyIDs.indexOf(_loc4_) == -1)
         {
            _defeatArmyIDs.push(_loc4_);
            $bornArmies.concat(_loc5_.nextViewArmies);
            $bornArmies.concat(_loc5_.nextViewCorps);
            if(passed)
            {
               _firstPass = true;
            }
         }
      }
   }
}

