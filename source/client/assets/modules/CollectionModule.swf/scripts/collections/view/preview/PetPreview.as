package collections.view.preview
{
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import game.modules.town.view.PetAvatar;
   import mmo.ui.control.UISprite;
   
   public class PetPreview extends UISprite
   {
      
      public function PetPreview(id:uint)
      {
         var heroStand:PetAvatar = null;
         var offset:Array = null;
         super();
         addChild(UIManager.getUISkin("collection.previewPetBg"));
         heroStand = new PetAvatar();
         addChild(heroStand);
         heroStand.init(int(XmlManager.pet.children().(@id == id).attribute("action_tempID")));
         offset = XmlManager.pet.children().(@id == id).attribute("petUIoffset").split(",");
         heroStand.x = 65 + 36;
         heroStand.y = 240 - 15;
         if(offset.length == 2)
         {
            if(int(offset[0]) > 10000)
            {
               heroStand.x -= int(offset[0]) - 10000;
            }
            else
            {
               heroStand.x += int(offset[0]);
            }
            if(int(offset[1]) > 10000)
            {
               heroStand.y -= int(offset[1] - 10000);
            }
            else
            {
               heroStand.y += int(offset[1]);
            }
         }
      }
   }
}

