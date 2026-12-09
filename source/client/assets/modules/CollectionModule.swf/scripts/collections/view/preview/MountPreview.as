package collections.view.preview
{
   import flash.display.DisplayObject;
   import flash.utils.getDefinitionByName;
   import game.data.*;
   import game.manager.GlobalDataManager;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import game.model.player.PlayerInfo;
   import game.model.player.PlayerType;
   import mmo.ui.control.UISprite;
   
   public class MountPreview extends UISprite
   {
      
      public var info:PlayerInfo;
      
      public var role:Object;
      
      public function MountPreview(id:uint)
      {
         var ClassReference:Class;
         super();
         addChild(UIManager.getUISkin("collection.previewMountBg"));
         ClassReference = getDefinitionByName("train.map.player.HeroRole") as Class;
         this.info = new PlayerInfo();
         this.info.uid = MainData.getInstance().userData.uid;
         this.info.uniqueId = this.info.uid.toString();
         this.info.type = PlayerType.human;
         this.info.name = MainData.getInstance().userData.uname;
         this.info.typeid = XmlManager.roleConf.role.(@htid == MainData.getInstance().groupData.roleModle.htid)[0].@imgID;
         this.info.roleTemplateID = MainData.getInstance().groupData.roleModle.htid;
         this.info.dress = GlobalDataManager.instance.heroInfo.dress;
         this.role = new ClassReference();
         this.role.info = this.info;
         this.role.head.setTxtColor(16772489);
         this.role.initRole(this.info.typeid,this.info.roleTemplateID,this.info.dress,-1,-1);
         this.role.x = 315;
         this.role.y = 317;
         addChild(this.role as DisplayObject);
         this.role.info.horseId = id;
         this.role.info.roleTemplateID = GlobalDataManager.instance.heroInfo.roleTemplateID;
         this.role.info.dress = GlobalDataManager.instance.heroInfo.dress;
         this.role.setAvatar(12,this.role.info.horseId,this.role.info.dress,this.role.info.roleTemplateID);
         this.role.showHuman(false);
         this.role.showHeadTag(false);
         if(id == 14)
         {
            this.role.y = 360;
         }
         else
         {
            this.role.y = 317;
         }
         if(id == 30)
         {
            this.role.x = 255;
         }
         else
         {
            this.role.x = 315;
         }
         this.role.x -= 135;
         this.role.y -= 61;
      }
   }
}

