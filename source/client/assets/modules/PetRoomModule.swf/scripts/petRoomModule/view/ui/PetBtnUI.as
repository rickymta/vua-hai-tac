package petRoomModule.view.ui
{
   import flash.events.MouseEvent;
   import game.data.MainData;
   import game.data.pet.PetSkillData;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ext.filter.FilterLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.ImgButton;
   import util.Globalization;
   
   public class PetBtnUI extends UISprite
   {
      
      private var petSkill:PetSkillSolt;
      
      public var followBtn:ImgButton;
      
      public var tishiImg:UISkin;
      
      private var _petId:int;
      
      public function PetBtnUI()
      {
         super();
         this.createUI();
      }
      
      private function createUI() : void
      {
         this.petSkill = new PetSkillSolt();
         this.petSkill.x = 115;
         this.petSkill.y = 10;
         this.followBtn = new ImgButton(UIManager.getMultiUISkin("petEquipBtn"));
         this.followBtn.x = 10;
         this.followBtn.y = 10;
         this.followBtn.setToolTip(Globalization.getString("expeditionWorld.121"));
         this.followBtn.addEventListener(MouseEvent.CLICK,this.followBtnHandler);
         this.tishiImg = UIManager.getUISkin("petEuqipUiskin");
         this.tishiImg.x = 50;
         this.tishiImg.y = 144;
      }
      
      private function followBtnHandler(param1:MouseEvent) : void
      {
         if(this._petId > 30000)
         {
            if(MainData.getInstance().petDeputyData.cur_show_copet == this._petId)
            {
               AppFacade.instance.sendNotification(NoticeConst.CS_PET_SETSHOWPETID,[this._petId,0]);
            }
            else
            {
               AppFacade.instance.sendNotification(NoticeConst.CS_PET_SETSHOWPETID,[this._petId,this._petId]);
            }
         }
         else if(MainData.getInstance().petGroupData.cur_show_pet == this._petId)
         {
            AppFacade.instance.sendNotification(NoticeConst.CS_PET_SETSHOWPETID,[this._petId,0]);
         }
         else
         {
            AppFacade.instance.sendNotification(NoticeConst.CS_PET_SETSHOWPETID,[this._petId,this._petId]);
         }
      }
      
      public function setData(param1:int, param2:int) : void
      {
         var natureSkillId:int = 0;
         var idPet:int = 0;
         var petId:int = param1;
         var hasPetIndex:int = param2;
         this._petId = petId;
         natureSkillId = int(XmlManager.pet.children().(@id == _petId).attribute("natural_skills"));
         if(hasPetIndex != -1)
         {
            this.followBtn.enabled = true;
            idPet = petId > 30000 ? int(MainData.getInstance().petDeputyData.cur_show_copet) : int(MainData.getInstance().petGroupData.cur_show_pet);
            this.followBtn.enabled = idPet != petId;
            this.tishiImg.visible = idPet == petId;
         }
         else
         {
            this.followBtn.enabled = false;
            this.tishiImg.visible = false;
         }
         if(natureSkillId != 0)
         {
            this.petSkill.setData(new PetSkillData({
               "id":natureSkillId,
               "lv":1
            }));
            this.petSkill.visible = true;
         }
         else
         {
            this.petSkill.visible = false;
         }
         this.petSkill.filters = hasPetIndex != -1 ? [] : [FilterLib.enbaleFilter];
         addChild(this.followBtn);
         addChild(this.petSkill);
         addChild(this.tishiImg);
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

