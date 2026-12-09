package game.items.framework.items
{
   import game.items.framework.templates.Template_Fragment;
   
   public class Fragment extends Item
   {
      
      public function Fragment(param1:*)
      {
         super(param1);
      }
      
      public function canSplit() : Boolean
      {
         return Boolean(Template_Fragment(template).splitID != 0);
      }
   }
}

