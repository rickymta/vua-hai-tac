package petRoomModule.view.ui
{
   import game.manager.XmlManager;
   import game.modules.town.view.PetAvatar;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   
   public class PetImgUI extends UISprite
   {
      
      public var icon:PetAvatar;
      
      public var petName:Label;
      
      public var petTips:String;
      
      public var _petId:int;
      
      public function PetImgUI()
      {
         super();
         this.createUI();
      }
      
      private function createUI() : void
      {
         this.icon = new PetAvatar();
         this.icon.x = 65;
         this.icon.y = 138;
         this.icon.buttonMode = true;
         this.icon.mouseEnabled = true;
         this.icon.mouseChildren = true;
         addChild(this.icon);
         this.petName = new Label("",TextFormatLib.format_0xf5ee36_12px,null,true);
         this.petName.width = 160;
         this.petName.autoSize = "center";
         this.petName.y = 10;
         addChild(this.petName);
      }
      
      public function setData(param1:int, param2:int) : void
      {
         var actionId:int = 0;
         var pet_name:String = null;
         var type:String = null;
         var petUIoffset:Array = null;
         var petId:int = param1;
         var hasPetIndex:int = param2;
         this._petId = petId;
         actionId = int(XmlManager.pet.children().(@id == _petId).attribute("action_tempID"));
         pet_name = XmlManager.pet.children().(@id == _petId).attribute("name");
         type = XmlManager.pet.children().(@id == _petId).attribute("type");
         this.petTips = XmlManager.pet.children().(@id == _petId).attribute("description");
         petUIoffset = XmlManager.pet.children().(@id == _petId).attribute("petUIoffset").split(",");
         this.icon.init(actionId);
         this.petName.text = type == "" ? pet_name : pet_name + "\n" + "(" + type + ")";
         if(hasPetIndex != -1)
         {
            this.petName.filters = [];
            this.icon.filters = [];
         }
         else
         {
            this.icon.filters = [FilterLib.enbaleFilter];
            this.petName.filters = [FilterLib.enbaleFilter];
         }
         this.icon.setToolTip(this.petTips,"rightMiddle");
         if(petUIoffset.length == 2)
         {
            this.icon.x = 65;
            this.icon.y = 138;
            if(int(petUIoffset[0]) > 10000)
            {
               this.icon.x -= int(petUIoffset[0]) - 10000;
            }
            else
            {
               this.icon.x += int(petUIoffset[0]);
            }
            if(int(petUIoffset[1]) > 10000)
            {
               this.icon.y -= int(petUIoffset[1] - 10000);
            }
            else
            {
               this.icon.y += int(petUIoffset[1]);
            }
         }
      }
      
      override public function get height() : Number
      {
         return 165;
      }
      
      override public function get width() : Number
      {
         return 152;
      }
   }
}

