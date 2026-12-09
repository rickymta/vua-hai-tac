package game.data.spirit
{
   import game.manager.XmlManager;
   
   public class SpiritNatureSkillManager
   {
      
      private static var _instance:SpiritNatureSkillManager;
      
      private var data:XML;
      
      public function SpiritNatureSkillManager()
      {
         super();
         this.data = XmlManager.geniusSkillXml;
      }
      
      public static function get instance() : SpiritNatureSkillManager
      {
         _instance = _instance || new SpiritNatureSkillManager();
         return _instance;
      }
      
      public function getPetSkillByID(param1:String) : XML
      {
         var id:String = param1;
         return this.data.children().(@id == id)[0];
      }
   }
}

