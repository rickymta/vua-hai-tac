package game.items.framework.items
{
   import game.items.framework.templates.Template_GoodWill;
   import game.manager.XmlManager;
   
   public class GoodWill extends game.items.framework.items.Item
   {
      
      public function GoodWill(param1:*)
      {
         super(param1);
      }
      
      public static function getGiftTypeNameBytype(param1:int) : String
      {
         var type:int = param1;
         return XmlManager.goodWillTypeItem.children().(@id == type).@name;
      }
      
      public function get gift_type() : int
      {
         return Template_GoodWill(template).gift_type;
      }
      
      public function get haogan_baseValue() : int
      {
         return Template_GoodWill(template).haogan_baseValue;
      }
   }
}

