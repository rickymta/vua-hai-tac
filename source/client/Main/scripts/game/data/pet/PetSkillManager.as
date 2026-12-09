package game.data.pet
{
   import game.manager.XmlManager;
   
   public class PetSkillManager
   {
      
      private static var _instance:PetSkillManager;
      
      private var data:XML;
      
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
      
      public function getPetSkillByID(param1:String) : XML
      {
         var id:String = param1;
         return this.data.children().(@id == id)[0];
      }
   }
}

