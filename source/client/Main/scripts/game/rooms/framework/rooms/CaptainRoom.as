package game.rooms.framework.rooms
{
   import game.rooms.framework.templates.Template_CaptainRoom;
   
   public class CaptainRoom extends Room
   {
      
      public function CaptainRoom(param1:*)
      {
         super(param1);
      }
      
      public function getSailBaseBelly() : int
      {
         return Template_CaptainRoom(templete).sail_baseBelly;
      }
      
      public function train_num_per_vassal() : int
      {
         return Template_CaptainRoom(templete).train_num_per_vassal;
      }
      
      public function getMaxVassalNumBylv(param1:int) : int
      {
         var _loc3_:Array = null;
         var _loc2_:Array = Template_CaptainRoom(templete).subordinate_maxNumPerLv;
         var _loc4_:uint = 0;
         while(_loc4_ < _loc2_.length)
         {
            _loc3_ = String(_loc2_[_loc4_]).split("|");
            if(_loc3_[1] >= param1)
            {
               break;
            }
            _loc4_++;
         }
         return _loc3_[0];
      }
      
      public function get maxSailNum() : int
      {
         return Template_CaptainRoom(templete).maxSailnum;
      }
   }
}

