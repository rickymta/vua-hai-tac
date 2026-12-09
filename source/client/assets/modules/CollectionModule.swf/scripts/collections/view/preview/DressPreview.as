package collections.view.preview
{
   import game.data.MainData;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import game.modules.user.view.HeroInfoBoard.heroInfoPanel.equipList.HeroStandAnimationWithToolTip;
   import mmo.ui.control.UISprite;
   
   public class DressPreview extends UISprite
   {
      
      public function DressPreview(id:uint)
      {
         var dressArrStr:String = null;
         var htid:int = 0;
         var dressArr:Array = null;
         var i:int = 0;
         var dressItemStr:String = null;
         var heroStand:HeroStandAnimationWithToolTip = null;
         var dressItemArr:Array = null;
         var modelNameStr:String = null;
         var modleArr:Array = null;
         var modelName:String = null;
         super();
         addChild(UIManager.getUISkin("collection.previewHeroBg"));
         dressArrStr = XmlManager.itemsConf.children().item.(@id == id).attribute("use_getHtiditem_num");
         htid = int(MainData.getInstance().groupData.roleModle.htid);
         dressArr = dressArrStr.split(",");
         for(i = 0; i < dressArr.length; i++)
         {
            dressItemStr = dressArr[i];
            if(dressItemStr.indexOf(htid.toString()) != -1)
            {
               heroStand = new HeroStandAnimationWithToolTip();
               addChild(heroStand);
               dressItemArr = dressItemStr.split("|");
               modelNameStr = XmlManager.itemsConf.children().item.(@id == dressItemArr[1]).attribute("canDressHero");
               modleArr = modelNameStr.split("|");
               modelName = modleArr[1];
               if(modelName != "")
               {
                  heroStand.refreshWithSWFName(modelName,htid);
               }
               else
               {
                  heroStand.refresh(htid);
               }
               heroStand.x = 336 / 2 - 122 / 2 - 17;
               heroStand.y = 315 / 2 - 200 / 2;
               break;
            }
         }
      }
   }
}

