package game.data.pet
{
   import game.manager.XmlManager;

   /**
    * Ruffle compatibility patch: getPetSkillByID ran the E4X filter
    * data.children().(@id == id) on every call, which is very slow under Ruffle. The pet skill
    * config is now indexed once by @id (string comparison, as the filter did with a String
    * argument; the first matching node wins, like [0]).
    */
   public class PetSkillManager
   {

      private static var _instance:PetSkillManager;

      private var data:XML;

      private var _byId:Object;

      public function PetSkillManager()
      {
         super();
         this.data = XmlManager.petSkill;
      }

      public static function get instance() : PetSkillManager
      {
         _instance = _instance || new PetSkillManager();
         return _instance;
      }

      private function nodeById(param1:String) : XML
      {
         var _loc2_:XML = null;
         var _loc3_:XMLList = null;
         var _loc4_:String = null;
         if(this._byId == null)
         {
            this._byId = {};
            for each(_loc2_ in this.data.children())
            {
               _loc3_ = _loc2_.attribute("id");
               if(_loc3_.length() > 0)
               {
                  _loc4_ = String(_loc3_);
                  if(!this._byId.hasOwnProperty(_loc4_))
                  {
                     this._byId[_loc4_] = _loc2_;
                  }
               }
            }
         }
         if(param1 == null || !this._byId.hasOwnProperty(param1))
         {
            return null;
         }
         return this._byId[param1];
      }

      public function getPetSkillByID(param1:String) : XML
      {
         return this.nodeById(param1);
      }
   }
}
