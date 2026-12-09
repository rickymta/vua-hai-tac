package servicechallengeworship.compent
{
   import flash.display.DisplayObject;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import flashx.textLayout.formats.TextAlign;
   import game.data.MainData;
   import game.items.ItemManager;
   import game.items.framework.interfaces.IBasicInterface;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.Core;
   import mmo.ui.control.ItemRender;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.scrollPane.ScrollPane;
   import mmo.utils.GeneralUtil;
   import mx.utils.StringUtil;
   import servicechallengeworship.util.ServiceChallengeWorshipUtil;
   import util.Globalization;
   import util.time.TimeManager;
   
   public class TreatItem extends ItemRender
   {
      
      private var btn:Button;
      
      private var cost:Label;
      
      private var add:Label;
      
      private var nameLabel:Label;
      
      private var iconParent:Sprite;
      
      private var scrollPanel:ScrollPane;
      
      public function TreatItem()
      {
         var _loc1_:DisplayObject = null;
         super();
         _loc1_ = addChild(UIManager.getUISkin("bg_hero_normal"));
         _loc1_.width = 230;
         _loc1_.height = 170;
         this.btn = addChild(new Button(Globalization.getString("servicechallengeworship.27"),null,60,UIManager.getMultiUISkin("button_big"))) as Button;
         this.btn.x = 62;
         this.btn.y = 119;
         this.btn.addEventListener(MouseEvent.CLICK,this.onclick);
         this.iconParent = addChild(new Sprite()) as Sprite;
         this.iconParent.x = 5;
         this.iconParent.y = 30;
         var _loc2_:Sprite = addChild(new Sprite()) as Sprite;
         _loc2_.x = 80;
         _loc2_.y = 5;
         _loc1_ = _loc2_.addChild(UIManager.getUISkin("pane_bg_light"));
         _loc1_.x = 0;
         _loc1_.y = 15;
         _loc1_.width = 150;
         _loc1_.height = 100;
         this.nameLabel = _loc2_.addChild(new Label("",null,null,true)) as Label;
         this.nameLabel.x = 70;
         this.nameLabel.y = -3;
         this.nameLabel.autoSize = TextAlign.CENTER;
         this.scrollPanel = new ScrollPane(137,85);
         this.scrollPanel.x = 8;
         this.scrollPanel.y = 21;
         _loc2_.addChild(this.scrollPanel);
         this.add = new Label("",null,null,true);
         this.add.x = 5;
         this.scrollPanel.addToPane(this.add);
         this.cost = _loc2_.addChild(new Label()) as Label;
         this.cost.x = -30;
         this.cost.y = 142;
      }
      
      protected function onclick(param1:MouseEvent) : void
      {
         var xml:XML = null;
         var worship_time:* = undefined;
         var maxWorshipCount:int = 0;
         var id:int = 0;
         var max:Number = NaN;
         var now:Number = NaN;
         var currentId:int = 0;
         var currentXml:XML = null;
         var time:Date = null;
         var time2:Date = null;
         var addGoodsArr1:Array = null;
         var gridCount:int = 0;
         var addGoodsArr1Value:* = undefined;
         var addGoodsArr2:Array = null;
         var it:IBasicInterface = null;
         var end:Number = NaN;
         var np:Point = null;
         var event:MouseEvent = param1;
         xml = XmlManager.worship.worship.(@id == data.type)[0];
         if(xml.@addGoods.toString() != "")
         {
            addGoodsArr1 = xml.@addGoods.toString().split(",");
            gridCount = 0;
            for each(addGoodsArr1Value in addGoodsArr1)
            {
               addGoodsArr2 = addGoodsArr1Value.split("|");
               it = ItemManager.getInstance().getItemTemplate(addGoodsArr2[0]);
               if(it.maxStacking == 1)
               {
                  gridCount += int(addGoodsArr2[1]);
               }
               else
               {
                  gridCount++;
               }
            }
            if(MainData.getInstance().bagData.userBag.getLastGridsNum() < gridCount)
            {
               AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("servicechallengeworship.35"),
                  "point":new Point(Core.stgW >> 1,Core.stgH >> 1)
               });
               return;
            }
         }
         worship_time = MainData.getInstance().serviceChallengeData.worship_time;
         maxWorshipCount = ServiceChallengeWorshipUtil.maxWorshipCount();
         id = ServiceChallengeWorshipUtil.currentId();
         xml = XmlManager.getXml("conquest").children().(@id == id)[0];
         max = Number(GeneralUtil.parseDate(xml.@last_time.toString().split(",").pop().split("|")[1]).getTime());
         now = Number(TimeManager.getInstance().getTime());
         currentId = int(MainData.getInstance().serviceChallengeData.id);
         currentXml = XmlManager.getXml("conquest").children().(@id == currentId)[0];
         if(currentXml.@endTime.toString() != "")
         {
            end = Number(GeneralUtil.parseDate(currentXml.@endTime.toString()).getTime());
            if(now > end)
            {
               np = new Point(Core.stgW >> 1,Core.stgH >> 1);
               AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("servicechallengeworship.34"),
                  "point":np
               });
               return;
            }
         }
         time = new Date();
         time.setTime(worship_time);
         time2 = new Date();
         time2.setTime(max);
         if(worship_time > max)
         {
            np = new Point(Core.stgW >> 1,Core.stgH >> 1);
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("servicechallengeworship.28"),
               "point":np
            });
            return;
         }
         AppFacade.instance.sendNotification(NoticeConst.CS_SERVICEOLYMPIC_WORSHIP,{
            "type":data.type,
            "x":this.stage.mouseX,
            "y":this.stage.mouseY
         });
      }
      
      override public function setData(param1:Object, param2:Array = null) : void
      {
         var xml:XML = null;
         var data:Object = param1;
         var expitemsArr:Array = param2;
         super.setData(data,expitemsArr);
         xml = XmlManager.worship.worship.(@id == data.type)[0];
         this.nameLabel.htmlText = StringUtil.substitute(Globalization.getString("servicechallengeworship.29"),xml.@name,xml.@color);
         this.cost.htmlText = ServiceChallengeWorshipUtil.costLabel(null,data.type,"\n");
         this.add.htmlText = StringUtil.substitute(Globalization.getString("servicechallengeworship.30"),ServiceChallengeWorshipUtil.addLabel(null,data.type,"\n",0));
         while(this.iconParent.numChildren != 0)
         {
            this.iconParent.removeChildAt(0);
         }
         this.iconParent.addChild(UIManager.getUISkin("ServiceChallengeFood" + data.type));
      }
   }
}

