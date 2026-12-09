package game.modules.user.control
{
   import game.data.MainData;
   import game.data.group.HeroDetailData;
   import game.items.framework.items.ElementItem;
   import game.items.framework.items.Equipment;
   import game.items.framework.items.FashionDress;
   import game.items.framework.items.PartnerDress;
   import game.items.framework.items.TreasureItem;
   import game.items.framework.templates.Template_Dress;
   import game.items.framework.templates.Template_Element;
   import game.items.framework.templates.Template_Equipment;
   import game.items.framework.templates.Template_PartnerDress;
   import game.items.framework.templates.Template_Treasure;
   import game.manager.XmlManager;
   import game.modules.user.model.HeroEquipItemProxy;
   import game.modules.user.model.RequestEquipItemADT;
   import game.mvc.NoticeConst;
   import mmo.Config;
   import mmo.ext.font.TextFormatLib;
   import mx.utils.StringUtil;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   import util.Globalization;
   
   public class EquipItemCommand extends SimpleCommand
   {
      
      public function EquipItemCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var requestData:RequestEquipItemADT = null;
         var equipData:Array = null;
         var needLevel:int = 0;
         var needRebirthNum:int = 0;
         var herodata:HeroDetailData = null;
         var item:Equipment = null;
         var treasure:TreasureItem = null;
         var element:ElementItem = null;
         var tips:String = null;
         var dressRequestData:RequestEquipItemADT = null;
         var dress:FashionDress = null;
         var dressNeedLevel:int = 0;
         var herodata1:HeroDetailData = null;
         var partnerDress:PartnerDress = null;
         var heroModuleId:int = 0;
         var tips2:String = null;
         var tips3:String = null;
         var notification:INotification = param1;
         var proxy:HeroEquipItemProxy = this.facade.retrieveProxy(HeroEquipItemProxy.NAME) as HeroEquipItemProxy;
         switch(notification.getName())
         {
            case NoticeConst.CS_EUIP_ITEM:
               requestData = notification.getBody() as RequestEquipItemADT;
               item = requestData.item as Equipment;
               needLevel = (item.template as Template_Equipment).lvLimit;
               needRebirthNum = (item.template as Template_Equipment).equip_needRebirthNum;
               herodata = MainData.getInstance().groupData.indexHeroByid(requestData.hid);
               if(Boolean(herodata) && (herodata.level >= needLevel || herodata.rebirthNum >= needRebirthNum))
               {
                  proxy.sendAddArmingCommand(notification.getBody());
               }
               else
               {
                  tips = Globalization.getString("hero.88") + ":" + needLevel;
                  if(needRebirthNum < Config.MAX_REBIRTHNUM)
                  {
                     tips += StringUtil.substitute(Globalization.getString("infoMc.50"),needRebirthNum);
                  }
                  sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":tips,
                     "textFormat":TextFormatLib.format_0xff0000_12px
                  });
               }
               break;
            case NoticeConst.CS_UNEUIP_ITEM:
               if(MainData.getInstance().bagData.userBag.getLastGridsNum() > 0)
               {
                  proxy.sendRemoveArmingCommand(notification.getBody());
               }
               else
               {
                  sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":Globalization.getString("hero.89"),
                     "textFormat":TextFormatLib.format_0xff0000_12px
                  });
               }
               break;
            case NoticeConst.CS_EUIP_EXCHANGE:
               equipData = notification.getBody() as Array;
               if(equipData[0] == equipData[1])
               {
                  sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":Globalization.getString("hero.90"),
                     "textFormat":TextFormatLib.format_0xff0000_12px
                  });
               }
               else if(MainData.getInstance().groupData.isEquipCanExchange(equipData[0],equipData[1],equipData[2]))
               {
                  proxy.sendExhcangeArmingCommand(notification.getBody());
               }
               else
               {
                  sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":Globalization.getString("hero.91"),
                     "textFormat":TextFormatLib.format_0xff0000_12px
                  });
               }
               break;
            case NoticeConst.CS_TREASURE_EXCHANGE:
               equipData = notification.getBody() as Array;
               if(equipData[0] == equipData[1])
               {
                  sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":Globalization.getString("hero.140"),
                     "textFormat":TextFormatLib.format_0xff0000_12px
                  });
               }
               else if(MainData.getInstance().groupData.isTreasureCanExchange(equipData[0],equipData[1],equipData[2]))
               {
                  proxy.sendExhcangeTreasureCommand(notification.getBody());
               }
               else
               {
                  sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":Globalization.getString("hero.141"),
                     "textFormat":TextFormatLib.format_0xff0000_12px
                  });
               }
               break;
            case NoticeConst.CS_TREASURE_AND_EQUIP_EXCHANGE_ALL:
               proxy.sendExhcangeAllTreasureEquipCommand(notification.getBody());
               break;
            case NoticeConst.CS_REQUEST_EQUIP_DRESS:
               dressRequestData = notification.getBody() as RequestEquipItemADT;
               dress = dressRequestData.item as FashionDress;
               dressNeedLevel = (dress.template as Template_Dress).lvLimit;
               herodata1 = MainData.getInstance().groupData.indexHeroByid(dressRequestData.hid);
               if(Boolean(herodata1) && herodata1.level < dressNeedLevel)
               {
                  sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":Globalization.getString("hero.88") + ":" + needLevel,
                     "textFormat":TextFormatLib.format_0xff0000_12px
                  });
               }
               else if(dress.indexHeroCanDress(herodata1.htid.toString()) < 0)
               {
                  sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":Globalization.getString("herodress.4"),
                     "textFormat":TextFormatLib.format_0xff0000_12px
                  });
               }
               else
               {
                  proxy.sendAddDressCommand(notification.getBody());
               }
               break;
            case NoticeConst.CS_REQUEST_UNEQUIP_DRESS:
               if(MainData.getInstance().bagData.userBag.getLastGridsNum() > 0)
               {
                  proxy.sendRemoveDressCommand(notification.getBody());
               }
               else
               {
                  sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":Globalization.getString("hero.89"),
                     "textFormat":TextFormatLib.format_0xff0000_12px
                  });
               }
               break;
            case NoticeConst.CS_ADDPARTNERDRESSITEM:
               dressRequestData = notification.getBody() as RequestEquipItemADT;
               partnerDress = dressRequestData.item as PartnerDress;
               herodata1 = MainData.getInstance().groupData.indexHeroByid(dressRequestData.hid);
               heroModuleId = int(XmlManager.heroTemplete.children().(@htid == herodata1.htid).attribute("modelId"));
               if(int(Template_PartnerDress(partnerDress.template).is_special) == 0)
               {
                  if(herodata1.isRole)
                  {
                     sendNotification(NoticeConst.POP_TEXT_TIPS,{
                        "text":"Nhân vật chính không thể mang",
                        "textFormat":TextFormatLib.format_0xff0000_12px
                     });
                  }
                  else
                  {
                     proxy.sendAddPartnetDressCommand(notification.getBody());
                  }
               }
               else if(heroModuleId == int(Template_PartnerDress(partnerDress.template).dressHero))
               {
                  proxy.sendAddPartnetDressCommand(notification.getBody());
               }
               else
               {
                  sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":Globalization.getString("herodress.4"),
                     "textFormat":TextFormatLib.format_0xff0000_12px
                  });
               }
               break;
            case NoticeConst.CS_REMOVEPARTNERDRESSITEM:
               if(MainData.getInstance().bagData.userBag.getLastGridsNum() > 0)
               {
                  proxy.sendRemoveParnterDressCommand(notification.getBody());
               }
               else
               {
                  sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":Globalization.getString("hero.89"),
                     "textFormat":TextFormatLib.format_0xff0000_12px
                  });
               }
               break;
            case NoticeConst.CS_REQUEST_EQUIP_TREASURE:
               requestData = notification.getBody() as RequestEquipItemADT;
               treasure = requestData.item as TreasureItem;
               needLevel = (treasure.template as Template_Treasure).lvLimit;
               needRebirthNum = (treasure.template as Template_Treasure).equip_needRebirthNum;
               herodata = MainData.getInstance().groupData.indexHeroByid(requestData.hid);
               if(Boolean(herodata) && (herodata.level >= needLevel || herodata.rebirthNum >= needRebirthNum))
               {
                  proxy.sendAddTreasureCommand(notification.getBody());
               }
               else
               {
                  tips2 = Globalization.getString("hero.88") + ":" + needLevel;
                  if(needRebirthNum < Config.MAX_REBIRTHNUM)
                  {
                     tips2 += StringUtil.substitute(Globalization.getString("infoMc.50"),needRebirthNum);
                  }
                  sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":tips2,
                     "textFormat":TextFormatLib.format_0xff0000_12px
                  });
               }
               break;
            case NoticeConst.CS_REQUEST_UNEQUIP_TREASURE:
               if(MainData.getInstance().bagData.userBag.getLastGridsNum() > 0)
               {
                  proxy.sendRemoveTreasureCommand(notification.getBody());
               }
               else
               {
                  sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":Globalization.getString("hero.89"),
                     "textFormat":TextFormatLib.format_0xff0000_12px
                  });
               }
               break;
            case NoticeConst.CS_REQUEST_EQUIP_ELEMENT:
               requestData = notification.getBody() as RequestEquipItemADT;
               element = requestData.item as ElementItem;
               needLevel = (element.template as Template_Element).lvLimit;
               needRebirthNum = (element.template as Template_Element).equip_needRebirthNum;
               herodata = MainData.getInstance().groupData.indexHeroByid(requestData.hid);
               if(Boolean(herodata) && (herodata.level >= needLevel || herodata.rebirthNum >= needRebirthNum))
               {
                  proxy.sendAddElementCommand(notification.getBody());
               }
               else
               {
                  tips3 = Globalization.getString("hero.88") + ":" + needLevel;
                  if(needRebirthNum < Config.MAX_REBIRTHNUM)
                  {
                     tips3 += StringUtil.substitute(Globalization.getString("infoMc.50"),needRebirthNum);
                  }
                  sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":tips3,
                     "textFormat":TextFormatLib.format_0xff0000_12px
                  });
               }
               break;
            case NoticeConst.CS_REQUEST_UNEQUIP_ELEMENT:
               if(MainData.getInstance().bagData.userBag.getLastGridsNum() > 0)
               {
                  proxy.sendRemoveElementCommand(notification.getBody());
               }
               else
               {
                  sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":Globalization.getString("hero.89"),
                     "textFormat":TextFormatLib.format_0xff0000_12px
                  });
               }
               break;
            case NoticeConst.CS_ELEMENT_EXCHANGE:
               equipData = notification.getBody() as Array;
               if(equipData[0] == equipData[1])
               {
                  sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":Globalization.getString("hero.140"),
                     "textFormat":TextFormatLib.format_0xff0000_12px
                  });
               }
               else if(MainData.getInstance().groupData.isElementCanExchange(equipData[0],equipData[1],equipData[2]))
               {
                  proxy.sendExhcangeElementCommand(notification.getBody());
               }
               else
               {
                  sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":Globalization.getString("hero.185"),
                     "textFormat":TextFormatLib.format_0xff0000_12px
                  });
               }
         }
      }
   }
}

